#!/usr/bin/env python3

import glob
import os
import sys
import shutil
from pathlib import Path

PAGES_TO_COPY = ["support"]

HUGO_LANG_CODES = [
  "en", "ar", "bg", "ca", "cs", "da", "de", "es", "fa", "fi", "fr", "gl", "hr", "hu", "id", "it", "ja", "ko", "ml", "nb", "nl", "pl", "pt", "ro", "ru", "sk", "sv", "tr", "uk", "vi", "zh"
]

HUGO_BUILD_DIR = ""
WWW_DIR = ""

def copy_page(page_name):
  page_source = HUGO_BUILD_DIR / page_name / "index.html"

  if page_source.exists():
    page_target = WWW_DIR / page_name / "index.html"
    page_target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(page_source, page_target)
    print(f"Copied: {page_source} -> {page_target}")
  else:
    print(f"Warning: Main page not found: {page_source}")

  # Copy language-specific pages
  for lang in HUGO_LANG_CODES:
    lang_page_source = HUGO_BUILD_DIR / lang / page_name / "index.html"

    if not lang_page_source.exists():
      continue

    lang_page_target = WWW_DIR / lang / page_name / "index.html"
    lang_page_target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(lang_page_source, lang_page_target)
    print(f"Copied: {lang_page_source} -> {lang_page_target}")

  # webwml would have built an existing page maybe like support.html
  (WWW_DIR / f"{page_name}.html").unlink(missing_ok=True)
  
  # There will also be support.fr.html etc.
  other_lang_pages = glob.glob(str(WWW_DIR / f"{page_name}.*.html"))
  for file_path in other_lang_pages:
    Path(file_path).unlink(missing_ok=True)

if len(sys.argv) != 3:
  print("Usage: python3 this-script.py <hugo_build_dir> <www_dir>")
  sys.exit(0)

HUGO_BUILD_DIR = Path(sys.argv[1]).resolve()
WWW_DIR = Path(sys.argv[2]).resolve()

for page_name in PAGES_TO_COPY:
  print(f"Copying page: {page_name}")
  try:
    copy_page(page_name)
  except Exception as e:
    print(f"Error copying page '{page_name}': {e}")

static_dirs = ["css", "media"]
for asset_dir in static_dirs:
  source_path = HUGO_BUILD_DIR / asset_dir
  target_asset_path = WWW_DIR / asset_dir
  shutil.copytree(source_path, target_asset_path, dirs_exist_ok=True)

print("Copied assets")