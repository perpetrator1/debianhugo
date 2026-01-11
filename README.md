# Debian Website

This is the git repository for the Debian hugo theme.

## Prerequisites

- [Hugo (v0.131.0-extended)](https://github.com/gohugoio/hugo/releases/tag/v0.131.0)

## Development

Clone and run `hugo server`.

## Deployment

Directory structure:

- debianhugo
- webwml
- www

Make webwml build to www. Then do:

```bash
cd debianhugo
git pull
make build
bundle install
bundle exec scripts/merge-hugo-output-to-webwml-output.rb public ../www
```

Read the python script to know what all should be copied

On website changes, `rm -rf www`, repeat.

## News pages migration

Make webwml compile all news pages. Do this in `../webwml`:

```bash
for lang in arabic bulgarian catalan chinese croatian czech danish dutch finnish french galician german greek hungarian indonesian italian japanese korean norwegian persian polish portuguese romanian russian slovak spanish swedish turkish ukrainian vietnamese; do
  if [ -d "$lang/News" ]; then
    echo "Building News for $lang..."
    make -C "$lang/News"
  fi
done
```

Convert, copy as markdown:

```bash
find ../webwml -path "*/News/2025/*.wml" -type f -not -name "index.wml" | while read file; do
  basename=$(basename "$file" .wml)
  echo "Processing: $basename"
  bundle exec ruby scripts/news/copy-news-from-webwml.rb --news-file-name "$basename"
done
```