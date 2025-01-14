---
date: "{{ .Date }}"
draft: true
toc: true
title: "{{ replace .File.ContentBaseName `-` ` ` | title }}"
description: "{{ replace .File.ContentBaseName `-` ` ` | title }}"
---
