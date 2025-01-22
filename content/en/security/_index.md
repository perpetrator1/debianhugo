---
date: "2025-01-18T15:58:40+01:00"
toc: true
title: "Security Information"
description: "Security Information"
---

Experience has shown that security through obscurity never works. Therefore, public disclosure allows for quicker and better solutions of security problems. In that respect, this page addresses Debian's status regarding various known security holes, which could potentially affect the Debian operating system.

The Debian project coordinates many security advisories with other free software vendors, and as a result, these advisories are published the same day a vulnerability is made public. In order to receive the latest Debian security advisories, please subscribe to the [debian-security-announce](https://lists.debian.org/debian-security-announce/) mailing list.

> Debian takes security very seriously. We handle all security problems brought to our attention and ensure that they are corrected within a reasonable timeframe.

Debian also participates in security standardization efforts:

- The [Debian Security Advisories]({{<baseurl>}}security/#recent-advisories) are [CVE-Compatible]({{<baseurl>}}security/cve-compatibility)
- Debian [publishes]({{<baseurl>}}security/oval/) its security information using the [Open Vulnerability Assessment Language (OVAL)](https://github.com/CISecurity/OVALRepo)

## Keeping your Debian System secure

The packages [unattended-upgrades](https://packages.debian.org/stable/admin/unattended-upgrades) can be installed to keep the computer current with the latest security (and other) updates automatically. [The wiki entry](https://wiki.debian.org/UnattendedUpgrades) has more detailed information how to manually set up unattended-upgrades.

For more information about security issues in Debian, please refer to our [FAQ]({{<baseurl>}}security/faq) and our [documentation]({{<baseurl>}}doc/user-manuals#securing).

---

## Recent Advisories

These are the recent Debian Security Advisories (DSA) posted to the [debian-security-announce](https://lists.debian.org/debian-security-announce/) list. <a class="rss_logo" style="float: none;" href="/security/dsa-long">RSS</a>

**T** is the link to the [Debian Security Tracker](https://security-tracker.debian.org/tracker) information, the DSA number links to the announcement mail.

{{<dsa>}}

---

## Sources of Security Information

{{% security-sources %}}
