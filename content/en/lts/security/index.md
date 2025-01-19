---
date: "2025-01-19T17:25:57+01:00"
draft: false
toc: true
title: "LTS Security Information"
description: "LTS Security Information"
---

## Keeping your Debian LTS system secure

<img src="/media/thumbnails/Debian-LTS-2.png" style="float: right;" width="200" alt="" height="200">

The package [unattended-upgrades](https://packages.debian.org/stable/admin/unattended-upgrades) keeps the computer current with the latest security (and other) updates automatically. The [wiki](https://wiki.debian.org/UnattendedUpgrades) has detailed information about how to set up the package.

For more information about security issues in Debian, please refer to the [Debian Security Information]({{<baseurl>}}security).

---

## Recent Advisories

These are the recent Debian LTS Advisory (DLA) posted to the [debian-lts-announce](https://lists.debian.org/debian-lts-announce/) list. <a class="rss_logo" style="float: none;" href="/security/dsa-long">RSS</a>

{{<dla>}}

---

## Sources of Security Information

- [Debian Security Tracker](https://security-tracker.debian.org/) primary source for all security related information, search options
- [JSON list](https://security-tracker.debian.org/tracker/data/json) contains CVE description, package name, Debian bug number, package versions with fix, no DSA included
- [DSA list](https://salsa.debian.org/security-tracker-team/security-tracker/-/raw/master/data/DSA/list) contains DSA including date, related CVE's numbers, package versions with fix
- [DLA list](https://salsa.debian.org/security-tracker-team/security-tracker/-/raw/master/data/DLA/list) contains DLA including date, related CVE's numbers, package versions with fix
- [DSA announcements](https://lists.debian.org/debian-security-announce/) (Debian Security Advisories)
- [DLA announcements](https://lists.debian.org/debian-lts-announce/) (Debian Security Advisories of Debian LTS)
- <a class="rss_logo" style="float: none;" href="/security/dsa">RSS</a> of the DSA or <a class="rss_logo" style="float: none;" href="/security/dsa-long">RSS</a> long version including the text of the advisory
- <a class="rss_logo" style="float: none;" href="/security/dla">RSS</a> of the DLA or <a class="rss_logo" style="float: none;" href="/security/dla-long">RSS</a> long version including the text of the advisory
- [Oval files](/security/oval)
- Lookup a DSA (uppercase is important)
  e.g. `https://security-tracker.debian.org/tracker/DSA-3814`
- Lookup a DLA ( -1 is important)
  e.g. `https://security-tracker.debian.org/tracker/DLA-867-1`
- Lookup a CVE
  e.g. `https://security-tracker.debian.org/tracker/CVE-2017-6827`
- [Debian LTS FAQ](https://lts-team.pages.debian.net/wiki/FAQ). Your question may well be answered there already!
- [Debian LTS team contact information](https://lts-team.pages.debian.net/wiki/Contact)
