---
type: Action set
title: "Kidnap Companion Actions"
description: "Companion-side kidnap actions: ransom demands, interrogation, moving and untying captives."
resource: "Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/demandransom.yaml"
tags: [kidnap, ransom, interrogation]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Companion-side kidnap actions: ransom demands, interrogation, moving and untying captives. This concept documents 5 member source file(s): SkyrimNet Action Configs (5).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/demandransom.yaml` | DemandRansom | sa_captives | "Use when {{ player.name }} decides to ransom a held captive and wants the de... |
| `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/interrogatecaptive.yaml` | InterrogateCaptive | sa_captives | "Use when {{ player.name }} tells the speaker to question a held captive (mak... |
| `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/kidnapnpc.yaml` | KidnapNPC | sa_captives | "Use only when {{ player.name }} explicitly orders the speaker to abduct a na... |
| `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/movecaptive.yaml` | MoveCaptive | sa_captives | "Use when {{ player.name }} tells the speaker to move a captive already being... |
| `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/untiecaptive.yaml` | UntieCaptive | sa_captives | "Use when {{ player.name }} wants a held captive kept but treated more gently... |

# Example Action Config

Excerpt from `Actions/Kidnap-Companion/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/demandransom.yaml`:

```yaml
customCategory: sa_captives
name: DemandRansom
description: "Use when {{ player.name }} decides to ransom a held captive and wants the demand sent now. Word goes to the captive's home hold; within a day or two a courier brings the answer: gold for {{ player.name }}, or a refusal that sends armed searchers after the captive. Once per captivity, and only for someone abducted; a person held openly fetches no ransom. Not for idle talk of what they might be worth."
questEditorId: SeverActions
scriptName: SeverActions_Kidnap
executionFunctionName: DemandRansom
parameterMapping:
  - type: speaker
    name: akSpeaker
    description: the companion sending the demand
  - type: dynamic
    name: targetName
    description: "the captive's name, approximate is fine; leave empty when only one captive is held"
    optional: true
    default: ""
  - type: dynamic
    name: gold
    description: "gold to demand, only if the player named a figure; leave empty to let the captor set a fair price (asking far above it makes a refusal likelier)"
    optional: true
    default: 0
enabled: true
defaultPriority: 9
```

# Related

- [Arrest and Kidnap Scripts](/scripts/law-arrest.md) — Companion kidnap actions call into the kidnap script flows.

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
