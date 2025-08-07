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
python3 scripts/merge-hugo-output-to-webwml-output.py public ../www
```

Read the python script to know what all should be copied

On website changes, `rm -rf www`, repeat.
