#!/usr/bin/env ruby

require "nokogiri"
require "optparse"
require "reverse_markdown"
require "fileutils"
require "date"
require "stringex"
require "pry"

# key = webwml lang
# value = ISO code for hugo
LANGS = {
  "english"      => "en",
  "arabic"       => "ar",
  "bulgarian"    => "bg",
  "catalan"      => "ca",
  "chinese"      => "zh",
  "croatian"     => "hr",
  "czech"        => "cs",
  "danish"       => "da",
  "dutch"        => "nl",
  "finnish"      => "fi",
  "french"       => "fr",
  "galician"     => "gl",
  "german"       => "de",
  "greek"        => "el",
  "hungarian"    => "hu",
  "indonesian"   => "id",
  "italian"      => "it",
  "japanese"     => "ja",
  "korean"       => "ko",
  "norwegian"    => "no",
  "persian"      => "fa",
  "polish"       => "pl",
  "portuguese"   => "pt",
  "romanian"     => "ro",
  "russian"      => "ru",
  "slovak"       => "sk",
  "spanish"      => "es",
  "swedish"      => "sv",
  "turkish"      => "tr",
  "ukrainian"    => "uk",
  "vietnamese"   => "vi"
}

options = {}

OptionParser.new do |opts|
  opts.banner = "Usage: convert_news.rb --news-file-name FILENAME"

  opts.on("--news-file-name NAME", "News filename") do |v|
    options[:news_file_name] = v
  end
end.parse!

abort("Missing --news-file-name") unless options[:news_file_name]

script_dir = File.expand_path(File.dirname(__FILE__))
hugo_dir   = File.expand_path("../../", script_dir)
webwml_dir = File.expand_path("../../../webwml", script_dir)

year = "2025"

LANGS.each do |webwml_lang, lang_iso|
  news_dir = File.join(webwml_dir, webwml_lang, "News", year)
  webwml_file = File.join(
    news_dir,
    "#{options[:news_file_name]}.#{lang_iso}.html"
  )

  next unless File.exist?(webwml_file)

  html = File.read(webwml_file, encoding: "UTF-8")
  doc  = Nokogiri::HTML(html)

  # Parse date from filename (YYYYMMDDxxxx)
  date =
    Date.strptime(options[:news_file_name][0, 8], "%Y%m%d")
        .strftime("%Y-%m-%dT%H:%M:%SZ")

  title_element = doc.at_css("#content h1")

  title = title_element.inner_html.gsub(/<q>(.*?)<\/q>/, '"\1"').strip

  # Remove title and date paragraph from content
  title_element.remove
  doc.at_css("#content p:nth-child(1)")&.remove

  content_html = doc.at_css("#content").to_html

  content_markdown = ReverseMarkdown.convert(
    content_html,
    unknown_tags: :pass_through
  )

  # https://github.com/xijo/reverse_markdown/issues/34#issuecomment-3735326977
  # Insert a space before '[' if it is directly after a word character and followed by a Markdown link pattern
  content_markdown = content_markdown.gsub(/(\w)\[(.+?)\]\((.+?)\)/, '\1 [\2](\3)')

  alias_path =
    if webwml_lang == "english"
      "/News/#{year}/#{options[:news_file_name]}"
    else
      "/News/#{year}/#{options[:news_file_name]}.#{lang_iso}.html"
    end

  slug = title.to_url

  hugo_content = <<~MD
    ---
    date: #{date}
    draft: false
    toc: true
    title: '#{title}'
    slug: '#{slug}'
    aliases:
      - #{alias_path}
    ---
    #{content_markdown}
  MD

  output_dir = File.join(hugo_dir, "content", lang_iso, "news", year)
  FileUtils.mkdir_p(output_dir)

  output_file =
    File.join(output_dir, "#{options[:news_file_name]}-#{slug}.md")

  File.write(output_file, hugo_content)
end
