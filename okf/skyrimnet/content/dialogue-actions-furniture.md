---
type: Content YAML
title: "Dialogue actions & furniture YAMLs"
description: "Embedded dialogue-action lists (NFF follower controller, quest stage setter) and furniture-form YAML records (skyrim-esm IDs)."
resource: "plugins/skyrimnet/base/dialogue_actions/nff_follower_controller.yaml"
tags: [actions, furniture]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Embedded dialogue-action lists (NFF follower controller, quest stage setter) and furniture-form YAML records (skyrim-esm IDs). This concept documents 6 member source file(s): SkyrimNet Action Configs (6).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `plugins/skyrimnet/base/dialogue_actions/nff_follower_controller.yaml` | Nether's Follower Framework controller | - | Keeps the LLM from firing Nether's Follower Framework's controller dialogue. |
| `plugins/skyrimnet/base/dialogue_actions/quest_stage_setter_000c3698.yaml` | Quest stage setter TIF__000C3698 | - | Keeps the LLM from firing a line whose script sets a quest stage. |
| `plugins/skyrimnet/base/furniture/skyrim-esm_06CF36.yaml` | - | - | - |
| `plugins/skyrimnet/base/furniture/skyrim-esm_088415.yaml` | - | - | - |
| `plugins/skyrimnet/base/furniture/skyrim-esm_103442.yaml` | - | - | - |
| `plugins/skyrimnet/base/furniture/skyrim-esm_103445.yaml` | - | - | - |

# Example Action Config

Excerpt from `plugins/skyrimnet/base/dialogue_actions/nff_follower_controller.yaml`:

```yaml
kind: lists
name: Nether's Follower Framework controller
description: Keeps the LLM from firing Nether's Follower Framework's controller dialogue.
blacklist:
  - nwsFollowerController
```

# Citations

All 6 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
