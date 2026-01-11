#!/usr/bin/env ruby

require "fileutils"
require "pathname"

PAGES_TO_COPY = ["", "support", "download"]

HUGO_LANG_CODES = %w[
  en ar bg ca cs da de es fa fi fr gl hr hu id it ja ko ml nb nl pl pt ro ru sk sv tr uk vi zh
]

def copy_page(page_name)
  page_source = HUGO_BUILD_DIR / page_name / "index.html"

  if page_source.exist?
    page_target = WWW_DIR / page_name / "index.html"
    page_target.parent.mkpath
    FileUtils.cp(page_source, page_target)
    puts "Copied: #{page_source} -> #{page_target}"
  else
    puts "Warning: Main page not found: #{page_source}"
  end

  # Copy language-specific pages
  HUGO_LANG_CODES.each do |lang|
    lang_page_source = HUGO_BUILD_DIR / lang / page_name / "index.html"
    next unless lang_page_source.exist?

    lang_page_target = WWW_DIR / lang / page_name / "index.html"
    lang_page_target.parent.mkpath
    FileUtils.cp(lang_page_source, lang_page_target)
  end

  # webwml would have built an existing page maybe like support.html
  legacy_page = WWW_DIR / "#{page_name}.html"
  legacy_page.delete if legacy_page.exist?

  # There will also be support.fr.html etc.
  Dir.glob((WWW_DIR / "#{page_name}.*.html").to_s).each do |file_path|
    Pathname.new(file_path).delete
  end

  puts "Done: #{page_name}"
end

if ARGV.length != 2
  puts "Usage: ruby this-script.rb <hugo_build_dir> <www_dir>"
  exit 0
end

HUGO_BUILD_DIR = Pathname.new(ARGV[0]).expand_path
WWW_DIR        = Pathname.new(ARGV[1]).expand_path

PAGES_TO_COPY.each do |page_name|
  puts "Copying page: #{page_name}"
  begin
    copy_page(page_name)
  rescue => e
    puts "Error copying page '#{page_name}': #{e}"
  end
end

static_dirs = ["css", "media", "fonts"]
static_dirs.each do |asset_dir|
  source_path = HUGO_BUILD_DIR / asset_dir
  target_asset_path = WWW_DIR / asset_dir
  FileUtils.cp_r(source_path, target_asset_path)
end

puts "Copied assets"
