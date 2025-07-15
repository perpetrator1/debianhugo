---
date: "2025-01-31T04:10:49+01:00"
draft: false
toc: false
title: "Download Debian"
description: "Download an Debian image for installation, live booting/testing or cloud usage"
layout: download-home

installImageCard:
  heading: "Installation images"
  description: "Bootable images for installing the Debian operating system. They offer a user-friendly installation experience, accommodating a wide range of hardware configurations."
  positives:
    - Supports various hardware and architectures, including Intel/AMD 64-bit, ARMv7+, mips64el, ppc64el and riscv64.
    - Customize the installation to your needs with package selection and partitioning.
  link: "debian-installation-images"

liveImageCard:
  heading: "Debian live"
  description: "Try out Debian by booting a live system from a USB flash drive or also by CD and DVD without installing any files to your device."
  positives:
    - Comes with several choice of desktop environments (GNOME, KDE, Cinnamon, Xfce).
    - Includes the end user friendly Calamares installer.
    - Great for testing and troubleshooting.
  negatives:
    - Only available for Intel/AMD 64-bit!
  link: "debian-live"

cloudImageCard:
  heading: Cloud images
  description: Dedicated images for cloud environments, providing a seamless experience on various cloud platforms.
  positives:
    - Pre-configured for cloud platforms. 
    - Quick deployment and scaling.
    - Secure and efficient.

installationImages:
  heading: Installation images
  description: Bootable images providing a user-friendly installation experience that accommodates a wide range of hardware configurations. They support various hardware architectures, including x86 and ARM. See https://debian.org/download/alt/#installer-images for more download options
  stableHeader: Debian 12, Stable Release

# Do not localize

downloadUrls:
  netInstallerIso:
    amd64: /debian-cd/current/amd64/iso-cd/debian-12.10.0-amd64-netinst.iso
    arm64: /debian-cd/current/arm64/iso-cd/debian-12.10.0-arm64-netinst.iso
---
