#!/usr/bin/env ruby

require "nokogiri"
require "optparse"
require "reverse_markdown"
require "fileutils"
require "date"
require "json"
require "pathname"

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
    opts.banner = "Usage: convert_html_to_md.rb -i <input_html_file> [options]"

    opts.on("-i", "--input FILE", "Input HTML file to convert") do |v|
        options[:input] = File.expand_path(v)
    end

    opts.on("-o", "--output FILE", "Output Markdown file (optional, auto-derived if omitted)") do |v|
        options[:output] = File.expand_path(v)
    end

    opts.on("--webwml-dir DIR", "Path to webwml repository") do |v|
        options[:webwml_dir] = File.expand_path(v)
    end

    opts.on("--hugo-dir DIR", "Path to hugo repository") do |v|
        options[:hugo_dir] = File.expand_path(v)
    end

    opts.on("-v", "--verbose", "Show detailed logging information") do
        options[:verbose] = true
    end
end.parse!

if options[:input].nil?
    puts "Error: Missing required option -i / --input"
    exit 1
end

unless File.exist?(options[:input])
    puts "Error: Input file does not exist: #{options[:input]}"
    exit 1
end

# Rresolve paths
input_file = options[:input]
script_dir = File.expand_path(File.dirname(__FILE__))
webwml_dir = options[:webwml_dir] || File.expand_path("../../webwml", script_dir)
hugo_dir   = options[:hugo_dir] || File.expand_path("../", script_dir)

unless File.directory?(hugo_dir)
    puts "Error: Hugo directory does not exist or is not a directory: #{hugo_dir}"
    exit 1
end

# files to convert (input file + existing translations)
files_to_convert = [input_file]
is_under_webwml = false
lang_name = nil
lang_iso = nil

if File.directory?(webwml_dir)
    begin
        rel_path_to_webwml = Pathname.new(input_file).relative_path_from(Pathname.new(webwml_dir)).to_s
        is_under_webwml = !rel_path_to_webwml.start_with?("..")

        if is_under_webwml
            path_parts = rel_path_to_webwml.split(File::SEPARATOR)
            lang_name = path_parts.first
            lang_iso = LANGS[lang_name]

            if lang_iso.nil?
                filename = File.basename(input_file)
                if filename =~ /\.([^.]+)\.html$/
                        lang_iso = $1
                else
                    lang_iso = "en"
                end
            end

            relative_path_in_lang = path_parts[1..-1].join(File::SEPARATOR)

            # look for translations in other languages
            LANGS.each do |other_lang_name, other_lang_iso|
                next if other_lang_name == lang_name

                possible_rel_paths = []
                if relative_path_in_lang =~ /\.#{Regexp.escape(lang_iso)}\.html$/
                        possible_rel_paths << relative_path_in_lang.sub(/\.#{Regexp.escape(lang_iso)}\.html$/, ".#{other_lang_iso}.html")
                end
                possible_rel_paths << relative_path_in_lang.sub(/\.html$/, ".#{other_lang_iso}.html")
                possible_rel_paths << relative_path_in_lang

                possible_rel_paths.uniq.each do |other_rel_path|
                    other_file_path = File.join(webwml_dir, other_lang_name, other_rel_path)
                    if File.exist?(other_file_path)
                        files_to_convert << other_file_path
                        break
                    end
                end
            end
        end
    rescue ArgumentError
        is_under_webwml = false
    end
end

if !is_under_webwml && options[:output].nil?
    puts "Error: Input file is outside webwml directory, so --output (-o) is required."
    exit 1
end

files_to_convert.uniq.each do |target_file|
    if options[:verbose]
        puts "\n--- Converting File: #{target_file} ---"
    end

    target_is_under_webwml = false
    target_lang_name = nil
    target_lang_iso = nil
    target_relative_path_in_lang = nil
    target_original_relative_path_in_lang = nil

    if File.directory?(webwml_dir)
        begin
            target_rel_path = Pathname.new(target_file).relative_path_from(Pathname.new(webwml_dir)).to_s
            target_is_under_webwml = !target_rel_path.start_with?("..")

            if target_is_under_webwml
                target_path_parts = target_rel_path.split(File::SEPARATOR)
                target_lang_name = target_path_parts.first
                target_lang_iso = LANGS[target_lang_name]

                if target_lang_iso.nil?
                    target_filename = File.basename(target_file)
                    if target_filename =~ /\.([^.]+)\.html$/
                            target_lang_iso = $1
                    else
                        target_lang_iso = "en"
                    end
                end

                target_original_relative_path_in_lang = target_path_parts[1..-1].join(File::SEPARATOR)
                target_relative_path_in_lang = target_original_relative_path_in_lang.downcase
            end
        rescue ArgumentError
            target_is_under_webwml = false
        end
    end

    # output path
    output_file = (target_file == input_file) ? options[:output] : nil
    if output_file.nil?
        clean_rel = target_relative_path_in_lang.sub(/\.#{Regexp.escape(target_lang_iso)}\.html$/, "")
        clean_rel = clean_rel.sub(/\.html$/, "")

        base_name = File.basename(clean_rel)
        if base_name == "index"
            clean_rel = File.join(File.dirname(clean_rel), "_index.md")
        else
            clean_rel = "#{clean_rel}.md"
        end

        output_file = File.join(hugo_dir, "content", target_lang_iso, clean_rel)
    end
    output_file = Pathname.new(output_file).cleanpath.to_s

    # preserve original casing
    alias_path = nil
    if target_is_under_webwml
        clean_rel_alias = target_original_relative_path_in_lang.sub(/\.#{Regexp.escape(target_lang_iso)}\.html$/, "")
        clean_rel_alias = clean_rel_alias.sub(/\.html$/, "")

        if File.basename(clean_rel_alias) == "index"
            dir_name = File.dirname(clean_rel_alias)
            dir_path = (dir_name == "." ? "" : dir_name)

            if target_lang_name == "english"
                alias_path = "/#{dir_path}/"
            else
                alias_path = "/#{dir_path}/index.#{target_lang_iso}.html"
            end
        else
            if target_lang_name == "english"
                alias_path = "/#{clean_rel_alias}"
            else
                alias_path = "/#{clean_rel_alias}.#{target_lang_iso}.html"
            end
        end
        alias_path = alias_path.gsub(/\/+/, "/")
    end

    if options[:verbose]
        puts "Language Name:    #{target_lang_name}"
        puts "Language ISO:     #{target_lang_iso}"
        puts "Rel Path in Lang: #{target_relative_path_in_lang}"
        puts "Output File:      #{output_file}"
        puts "Alias Path:       #{alias_path}"
    end

    # read and parse HTML
    html = File.read(target_file, encoding: "UTF-8")
    doc  = Nokogiri::HTML(html)

    # extract title
    title_element = doc.at_css("#maincol h1") || doc.at_css("#content h1") || doc.at_css("h1")
    title = ""

    if title_element
        title_element.css("q").reverse_each do |q|
            q.replace(Nokogiri::XML::Text.new("\"#{q.text}\"", doc))
        end
        title = title_element.text.strip
        title_element.remove
    else
        title_tag = doc.at_css("title")
        if title_tag
            title = title_tag.text.strip
            title = title.sub(/^Debian\s*--\s*/i, "")
            title = title.sub(/\s*--\s*Debian$/i, "")
            title = title.strip
        else
            title = "Untitled"
        end
    end

    # extract and parse date
    date = nil
    date_meta = doc.at_css('meta[name="Modified"]')

    if date_meta && date_meta["content"]
        begin
            date = DateTime.parse(date_meta["content"]).strftime("%Y-%m-%dT%H:%M:%SZ")
        rescue => e
        end
    end

    if date.nil?
        filename = File.basename(target_file)
        if filename =~ /^(\d{8})/
                begin
            date = Date.strptime($1, "%Y%m%d").strftime("%Y-%m-%dT%H:%M:%SZ")
        rescue => e
        end
    end
end

date ||= File.mtime(target_file).strftime("%Y-%m-%dT%H:%M:%SZ")

# extract description and keywords
description_meta = doc.at_css('meta[name="description"]') || doc.at_css('meta[name="Description"]')
description = description_meta ? description_meta["content"].to_s.strip : nil

keywords_meta = doc.at_css('meta[name="keywords"]') || doc.at_css('meta[name="Keywords"]')
keywords = []
if keywords_meta && keywords_meta["content"]
    keywords = keywords_meta["content"].to_s.split(",").map(&:strip).reject(&:empty?).uniq
end

# find main container
container = doc.at_css("#maincol") || doc.at_css("#content") || doc.at_css("body")

# clean boilerplate
container.css("#second-nav, #breadcrumbs, #header, #footer, #pageLang, #fineprint, .votemenu, .hidecss, .clr, script").remove
container.xpath(".//comment()").remove

# process images
container.css("img").each do |img|
    src = img["src"]
    next if src.nil? || src.empty?
    next if src =~ %r{^(https?:)?//}

    resolved_path = if src.start_with?("/")
    File.expand_path(src.sub(/^\//, ""), webwml_dir)
else
    File.expand_path(src, File.dirname(target_file))
end

if !File.exist?(resolved_path) && src.start_with?("/")
    resolved_path = File.expand_path(File.join("english", src.sub(/^\//, "")), webwml_dir)
end

if !File.exist?(resolved_path) && target_is_under_webwml && target_lang_name != "english"
    begin
        lang_dir = File.join(webwml_dir, target_lang_name)
        rel_to_lang = Pathname.new(resolved_path).relative_path_from(Pathname.new(lang_dir)).to_s
        resolved_path = File.expand_path(rel_to_lang, File.join(webwml_dir, "english"))
    rescue => e
    end
end

if File.exist?(resolved_path)
    begin
        rel_to_webwml = Pathname.new(resolved_path).relative_path_from(Pathname.new(webwml_dir)).to_s
        target_static_path = File.join(hugo_dir, "static", rel_to_webwml)

        FileUtils.mkdir_p(File.dirname(target_static_path))
        FileUtils.cp(resolved_path, target_static_path)

        img["src"] = "/" + rel_to_webwml
        if options[:verbose]
            puts "Copied image: #{resolved_path} -> #{target_static_path}"
        end
    rescue => e
        puts "Warning: Failed to process image #{src}: #{e.message}"
    end
else
    puts "Warning: Image file not found: #{resolved_path} (src: #{src})"
end
  end

  # keep tables as raw HTML by replacing them with placeholders
  tables = []
  container.xpath(".//table[not(ancestor::table)]").each_with_index do |table, index|
      table.keys.each { |attr| table.remove_attribute(attr) }
      table.css("tr, th, td, caption").each do |el|
          el.keys.each do |attr|
              el.remove_attribute(attr) unless ["colspan", "rowspan"].include?(attr.downcase)
          end
      end
      tables << table.to_html
      table.replace(Nokogiri::XML::Text.new("TABLEPLACEHOLDER#{index}", doc))
  end

  # get inner HTML of container
  content_html = container.inner_html

  # convert to markdown
  content_markdown = ReverseMarkdown.convert(
      content_html,
      unknown_tags: :pass_through
  )

  # restore raw HTML tables
  tables.each_with_index do |table_html, index|
      content_markdown.gsub!("TABLEPLACEHOLDER#{index}", "\n\n" + table_html.strip + "\n\n")
  end

  content_markdown = content_markdown.gsub(/(\w)\[([^\]]+)\]\(([^)]+)\)/, '\1 [\2](\3)')

  hugo_content = <<~MD
  ---
  title: #{title.to_json}
  date: #{date}
  draft: false
  toc: true
  MD

  if description && !description.empty?
      hugo_content += "description: #{description.to_json}\n"
  end

  if keywords && !keywords.empty?
      hugo_content += "keywords: #{keywords.to_json}\n"
  end

  if alias_path && alias_path != "/"
      hugo_content += <<~MD
      aliases:
      - #{alias_path}
      MD
  end

  hugo_content += <<~MD
  ---
  #{content_markdown.strip}
  MD

  hugo_content = hugo_content.strip + "\n"

  FileUtils.mkdir_p(File.dirname(output_file))
  File.write(output_file, hugo_content)

  puts "Successfully converted: #{target_file} -> #{output_file}"
end
