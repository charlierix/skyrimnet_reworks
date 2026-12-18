---
type: Release
title: "CI Release Pipeline"
description: "GitHub Actions workflow building the release zip."
resource: ".github/workflows/release-zip.yml"
tags: [ci, release, github-actions]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

GitHub Actions workflow building the release zip. This concept documents 1 member source file(s): SkyrimNet Action Configs (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `.github/workflows/release-zip.yml` | Main Release | - | - |

# Example Action Config

Excerpt from `.github/workflows/release-zip.yml`:

```yaml
name: Main Release

on:
  push:
    tags:
      - "v*"
  workflow_dispatch:
    inputs:
      tag:
        description: "Version tag to test (e.g. v2.7.0)"
        required: true
        default: "v2.7.0"
        type: string
      dry_run:
        description: "Dry run (skip GitHub Release and Nexus Mods upload)"
        required: false
        default: true
        type: boolean

permissions:
  contents: write

```

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
