---
type: Config
title: "Model Presets"
description: "Model preset index plus recommended models and three OpenRouter presets (budget, default, performance)."
resource: "model-presets/index.yaml"
tags: [platform, presets, llm]
timestamp: 2026-12-18T05:22:11Z
---

# Overview

Model preset index plus recommended models and three OpenRouter presets (budget, default, performance). This concept documents 5 member source file(s): SkyrimNet Action Configs (5).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `model-presets/index.yaml` | - | - | SkyrimNet model-presets manifest. The dashboard fetches this once; (cached ~10 min) and... |
| `model-presets/presets/openrouter-budget.yaml` | - | - | Budget preset — the two Gemma-4 models rotate for dialogue, combat and; action selectio... |
| `model-presets/presets/openrouter-default.yaml` | - | - | Balanced preset — Gemma-4 31B (temp 1.0) rotates with DeepSeek v3.2 for; dialogue and a... |
| `model-presets/presets/openrouter-performance.yaml` | - | - | Premium preset — Sonnet 4.6 rotates with Gemma-4 31B for dialogue and; action selection... |
| `model-presets/recommended-models.yaml` | - | - | Recommended models surfaced in the dashboard's ModelPicker; "Recommended" section. Keys... |

# Example Action Config

Excerpt from `model-presets/index.yaml`:

```yaml
# SkyrimNet model-presets manifest. The dashboard fetches this once
# (cached ~10 min) and uses it to enumerate built-in presets and the
# recommended-models file. Drop a new YAML file into ./presets/ and
# add an entry below — no code change needed.
version: 1
recommended_models: recommended-models.yaml
presets:
  - id: openrouter-budget
    name: Budget
    provider: openrouter
    file: presets/openrouter-budget.yaml

  - id: openrouter-default
    name: Balanced
    provider: openrouter
    file: presets/openrouter-default.yaml

  - id: openrouter-performance
    name: Premium
    provider: openrouter
    file: presets/openrouter-performance.yaml
```

# Citations

All 5 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.4.2-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
