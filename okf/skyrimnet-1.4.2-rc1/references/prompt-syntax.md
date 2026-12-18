---
type: Reference
title: "Prompt File Syntax & Decorators"
description: "Token-level Inja template syntax for SkyrimNet .prompt files (expressions, control flow, functions, inheritance, whitespace control) plus where prompt files live in the content library and how custom decorators register through Papyrus."
resource: "docs/modding/prompt-file-syntax.md"
tags: [reference, inja, templates, syntax, decorators]
timestamp: 2026-12-17T23:34:00Z
---

# Overview

This reference documents the Inja template syntax that `.prompt` files use (a lighter dialect of Jinja2) and the prompt-file/decorator conventions around it: where prompt files live, how character bios combine, and how mods register their own decorators via Papyrus. Task-level guidance for building prompts is the [prompt creation workflow](/workflows/prompts.md); this page is the token-level lookup behind it.

This concept documents 2 member source files.

# Member Files

| File | Role |
|---|---|
| `docs/modding/prompt-file-syntax.md` | Inja template syntax reference: expressions, comments, statements, functions, inheritance, whitespace control |
| `docs/modding/prompts-and-decorators.md` | Where prompts live, character-bio combining, and custom decorator registration via Papyrus |

# Expressions (`{{ ... }}`)

Render variables and evaluate expressions:

- `{{ my_variable }}` — a plain variable
- `{{ decnpc(npc.UUID).name }}` — decorator call with field access
- `{{ array.1 }}` — numeric indexing
- `{{ variable + 1 }}` — arithmetic
- `{{ my_mods_custom_decorator(npc.UUID) }}` — a mod's registered decorator

# Comments (`{# ... #}`)

`{# This is a comment #}` is ignored in rendered output.

# Statements (`{% ... %}`)

## Loops

```
{% for item in get_nearby_npc_list(npc.UUID) %}
  {{ item }}
{% endfor %}
```

Key/value form over objects: `{% for key, value in object %} {{ key }}: {{ value }} {% endfor %}`.

Loop variables: `loop.index` (0-based), `loop.index1` (1-based), `loop.is_first`, `loop.is_last`, and `loop.parent.index` to reach an outer loop's index from a nested one.

## Conditionals

```
{% if condition %}
  ...
{% else if other_condition %}
  ...
{% else %}
  ...
{% endif %}
```

Supported operators: logical `and` / `or` / `not`; comparisons `<`, `>`, `==`, `!=`, `>=`, `<=`; membership `value in list`; grouping with `( ... )`.

## Assignments

```
{% set variable = value %}
{% set object.key = value %}
```

Assignment is for the current context only — not persistent and not accessible from other `.prompt` files, and it does not modify input data.

## Includes

`{% include "template_name" %}` inserts another template by name or filename.

# Functions

Used inside expressions as `{{ function(...) }}` — the complete built-in list from the syntax reference:

| Function | Description |
|---------|-------------|
| `upper(str)` / `lower(str)` | Convert case |
| `range(n)` | 0 to n-1 |
| `at(arr, i)` | Index into array |
| `length(arr)` | Count elements |
| `first(arr)` / `last(arr)` | First/last element |
| `sort(arr)` | Sort values |
| `join(arr, sep)` | Join with separator |
| `round(num, digits)` | Round |
| `odd(num)` / `even(num)` | Check parity |
| `divisibleBy(a, b)` | Check divisibility |
| `max(arr)` / `min(arr)` | Extremes |
| `int("2")`, `float("3.1")` | Convert types |
| `default(val, fallback)` | Use fallback if val is undefined |
| `exists("key")` / `existsIn(obj, "key")` | Key presence |
| `isString(val)`, `isArray(val)` and friends | Type checks (also `isBoolean`, `isFloat`, `isInteger`, `isNumber`, `isObject`) |

# Template Inheritance

```
{% extends "base.html" %}

{% block title %}
  Page Title
{% endblock %}

{% block content %}
  Hello!
{% endblock %}
```

- `extends` must be the first statement in the file.
- `{{ super() }}` inside a block renders the parent block's content.
- `super(n)` skips `n` inheritance levels.

# Whitespace Control

Global config flags: `trim_blocks = true` removes the newline after a statement block; `lstrip_blocks = true` strips whitespace before a block.

Manual trimming with `-`:

```
Hello       {{- name -}}     !
{% if x -%}
  Trimmed
{%- endif %}
```

This removes whitespace before/after the block and the newlines in between.

# Prompt File Placement (from prompts-and-decorators.md)

All prompts are defined in their prompt files in the **content library** — shipped defaults under `library/skyrimnet.base/prompts`, player and mod edits under `overlay/prompts` (the Beta 25 layout; see [migrating content to Beta 25](/workflows/migration-beta25.md)). This applies to every prompt, not only NPC speech: memory generation, action-selection prompts and prompts added through mods.

The most relevant sub-folders for adding your files:

| Folder | Behaviour |
|--------|-----------|
| `prompts/submodules/character_bio/` | All files combine into each character's bio, in folder order — the leading number controls placement (`0001_myMod.prompt` renders before anything else) |
| `prompts/submodules/system_head/` | System prompt components (marked TBA in the source) |

Character bios are always evaluated for a specific NPC, so the `npc` variable is available: `{{ decnpc(npc.UUID).name }} has been magically turned into a mudcrab`.

# Custom Decorators (Papyrus)

Decorators are functions callable from within a prompt that return some value. SkyrimNet supplies several native decorators (overview in the dashboard); mods register their own through Papyrus:

```
Function Init()
    SkyrimNetApi.RegisterDecorator(\
            "get_npc_mudcrab_status",\  ; Decorator name
            "MudcrabMod_Decorators",\ ; Script name that contains the function
            "GetMudcrabStatus") ; function name
EndFunction
```

Implement the registered function so it returns the data as JSON:

```
String Function GetMudcrabStatus(Actor akActor)
    return "{\"isMudcrab\": \"true\", \"mudcrabName\": \"Crabby Mc'" + akActor.GetDisplayName() + "\"}"
EndFunction
```

Any prompt can then call it: `{{ get_npc_mudcrab_status(npc.UUID).mudcrabName }}`. The C++ equivalent is `PublicRegisterDecorator` — see [core, action & event registration](/api/core-registration.md).

**Caution:** evaluating a mod-added decorator on an NPC that is neither speaker nor target raises a `decorator function not found` error. This can happen when looping over nearby NPCs and calling your decorator on them — this will not work:

```
{% for npc in get_nearby_npc_list(player.UUID) %}
    {{ get_npc_mudcrab_status(npc.UUID) }}
{% endfor %}
```

# Cross-links

- Task-level guidance using these tokens: [prompt creation workflow](/workflows/prompts.md).
- Content-library disk locations these folders map to: [migrating content to Beta 25](/workflows/migration-beta25.md).
- Trigger response templates using the same decorator/variable surface: [trigger creation workflow](/workflows/triggers.md).

# Citations

[1] `docs/modding/prompt-file-syntax.md` — expression forms; comments; loop, conditional, assignment and include statements; complete built-in function table; template inheritance; whitespace control.
[2] `docs/modding/prompts-and-decorators.md` — content-library prompt locations; character-bio combining and the `npc` variable; decorator overview; Papyrus custom-decorator registration and the speaker/target caution.
