from bs4 import BeautifulSoup
from datetime import datetime

import argparse
import html2text
import os
import re
from slugify import slugify

# This script converts a webwml news into hugo and puts it in the right place for all languages

# key = webwml lang
# value = ISO code for hugo
langs = {
  "english": "en",
  "arabic": "ar",
  "bulgarian": "bg",
  "catalan": "ca",
  "chinese": "zh",
  "croatian": "hr",
  "czech": "cs",
  "danish": "da",
  "dutch": "nl",
  "finnish": "fi",
  "french": "fr",
  "galician": "gl",
  "german": "de",
  "greek": "el",
  "hungarian": "hu",
  "indonesian": "id",
  "italian": "it",
  "japanese": "ja",
  "korean": "ko",
  "norwegian": "no",
  "persian": "fa",
  "polish": "pl",
  "portuguese": "pt",
  "romanian": "ro",
  "russian": "ru",
  "slovak": "sk",
  "spanish": "es",
  "swedish": "sv",
  "turkish": "tr",
  "ukrainian": "uk",
  "vietnamese": "vi"
}

def main():
  # Get the absolute path relative to the script location
  script_dir = os.path.dirname(os.path.realpath(__file__))

  hugo_dir = os.path.realpath(os.path.join(script_dir, "../../"))
  webwml_dir = os.path.realpath(os.path.join(script_dir, "../../../webwml"))

  parser = argparse.ArgumentParser(description="Accept news filename")
  parser.add_argument("--news-file-name", type=str, required=True, help="News filename")
  args = parser.parse_args()

  for webml_lang_code, lang_iso_code in langs.items():
    year = "2025"

    news_dir = os.path.join(webwml_dir, webml_lang_code, "News", year)
    webwml_news_file_name = args.news_file_name
    webwml_news_file_path = os.path.join(news_dir, f"{webwml_news_file_name}.{lang_iso_code}.html")

    if not os.path.exists(webwml_news_file_path):
      continue

    with open(webwml_news_file_path, "r", encoding="utf-8") as file:
      html = file.read()

      soup = BeautifulSoup(html, "html.parser")
      # 2025 06 02 . Sometimes there will be 02 or 03 at the end when there are 2/3 news per day
      date = datetime.strptime(webwml_news_file_name[0:8], "%Y%m%d").strftime("%Y-%m-%dT%H:%M:%SZ")
      title = soup.select_one("#content h1").text

      # Remove title in content
      soup.select_one("#content h1").decompose()

      text_maker = html2text.HTML2Text()
      text_maker.bypass_tables = True
      text_maker.body_width = 0 # No line wrapping

      quote_placeholders = []
      for i, q_tag in enumerate(soup.find_all('q')):
        placeholder = "__Q_TAG_PLACEHOLDER_{}__".format(i)
        quote_placeholders.append((placeholder, str(q_tag)))
        q_tag.insert_before(placeholder)
        q_tag.decompose()

      content = str(soup.find(id="content"))
      content_markdown = text_maker.handle(content)

      for placeholder, original_tag in quote_placeholders:
        content_markdown = content_markdown.replace(placeholder, original_tag)

      alias = f"/News/{year}/{webwml_news_file_name}" if webml_lang_code == "en" else f"/News/{year}/{webwml_news_file_name}.{lang_iso_code}.html"

      slug = slugify(title)

      hugo_news_content = f"""---
date: {date}
draft: false
toc: true
title: "{title}"
slug: "{slug}"
aliases:
  - {alias}
---
{content_markdown}
      """

      hugo_news_file_dir = os.path.join(hugo_dir, "content", lang_iso_code, "news", year)
      hugo_news_file_path = os.path.join(hugo_news_file_dir, f"{webwml_news_file_name}-{slug}.md")
      os.makedirs(hugo_news_file_dir, exist_ok=True)

      with open(hugo_news_file_path, "w") as f:
        f.write(hugo_news_content)

main()