# Debian Website

This is the git repository for the Debian Hugo Theme. More details about this project in the [wiki](https://salsa.debian.org/Deaththekidd/debianhugo/-/wikis/home)

## Prerequisites

- [Hugo (v0.131.0-extended)](https://github.com/gohugoio/hugo/releases/tag/v0.131.0)
- [Node.js (v18.19.0)](https://packages.debian.org/bookworm/nodejs)
- [NPM (v9.2.0)](https://packages.debian.org/bookworm/npm)

## Installation

```bash
git clone https://salsa.debian.org/Deaththekidd/debianhugo.git
cd debianhugo
```

For the full build of the site, external content needs to be fetched using some Perl scripts. This will take time. Use this for the full build:

```bash
sudo apt-get install libyaml-tiny-perl libxml-feedpp-perl
make install build-dir
```

If you just want to quickly hack on the site, you can simly run hugo:

```bash
hugo server
```
