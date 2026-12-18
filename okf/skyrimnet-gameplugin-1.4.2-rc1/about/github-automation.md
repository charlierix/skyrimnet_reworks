---
type: Reference
title: "GitHub Automation"
description: "Issue and pull-request templates plus CI workflows validating assets, publishing the base index and cleaning up prereleases."
resource: ".github/PULL_REQUEST_TEMPLATE.md"
tags: [meta, github, ci]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Issue and pull-request templates plus CI workflows validating assets, publishing the base index and cleaning up prereleases. This concept documents 6 member source file(s): SkyrimNet Action Configs (5); Documents (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `.github/ISSUE_TEMPLATE/bug_report.yml` | Bug Report | - | Something isn't working correctly |
| `.github/ISSUE_TEMPLATE/feature_request.yml` | Feature Request | - | Suggest a new feature or improvement |
| `.github/workflows/cleanup-prereleases.yml` | Cleanup test prereleases | - | - |
| `.github/workflows/publish-base-index.yml` | Publish base-index | - | Maintains base-index.json — the out-of-band base update channel SkyrimNet's; engine pol... |
| `.github/workflows/validate.yml` | Validate Assets | - | - |

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `.github/PULL_REQUEST_TEMPLATE.md` | 1.1KB | 29 | 5 |

# Example Action Config

Excerpt from `.github/ISSUE_TEMPLATE/bug_report.yml`:

```yaml
name: Bug Report
description: Something isn't working correctly
labels: ["bug"]
body:
  - type: textarea
    id: description
    attributes:
      label: What's happening?
      description: "Describe the bug in a few sentences. Include any error messages you see in-game or in the web UI."
      placeholder: "NPCs stop talking after fast traveling. The web UI shows 'connection refused' errors..."
    validations:
      required: true
  - type: textarea
    id: reproduce
    attributes:
      label: Steps to reproduce
      description: "What were you doing when it happened? Is it consistent or intermittent?"
      placeholder: |
        1. Started a new game in Whiterun
        2. Talked to Lydia, she responded normally
        3. Fast traveled to Riften
        4. Tried talking to any NPC — no response
```

# Document Contents

### `.github/PULL_REQUEST_TEMPLATE.md`

- ## Summary
- ## Changes
- ## Testing
- ## Release note
- ## Licensing

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
