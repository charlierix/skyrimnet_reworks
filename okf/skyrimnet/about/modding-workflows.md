---
type: Docs
title: "Modding workflow guides"
description: "Eight guides under docs/modding: content roots, actions, prompts, triggers, decorators, prompt-file syntax, mod integration and beta25 migration."
resource: "docs/modding/CONTENT_ROOTS.md"
tags: [docs, modding]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Eight guides under docs/modding: content roots, actions, prompts, triggers, decorators, prompt-file syntax, mod integration and beta25 migration. This concept documents 8 member source file(s): Documents (8).

# Member Files

## Documents

| File | Size | Lines | Top-level sections |
|---|---|---|---|
| `docs/modding/CONTENT_ROOTS.md` | 6.8KB | 87 | 3 |
| `docs/modding/MIGRATING_TO_BETA25.md` | 14.6KB | 297 | 18 |
| `docs/modding/WORKFLOW_ACTIONS.md` | 15.6KB | 556 | 36 |
| `docs/modding/WORKFLOW_MOD_INTEGRATION.md` | 13.7KB | 482 | 48 |
| `docs/modding/WORKFLOW_PROMPTS.md` | 26.4KB | 832 | 57 |
| `docs/modding/WORKFLOW_TRIGGERS.md` | 18.2KB | 450 | 28 |
| `docs/modding/prompt-file-syntax.md` | 3.0KB | 160 | 14 |
| `docs/modding/prompts-and-decorators.md` | 2.6KB | 67 | 5 |

# Document Contents

### `docs/modding/CONTENT_ROOTS.md`

- # Content Roots and the Release Each Needs
- ## The roots
- ## Rules that apply to every record root

### `docs/modding/MIGRATING_TO_BETA25.md`

- # Migrating SkyrimNet Content to Beta 25
- ## TL;DR
- ## What changed
- ## The Plugin Hub
- ## Folder layout on the player's machine
- ## Migrating the files
- ### Layout
- ### Trigger and action filenames
- # actions/givegold.yaml
- ### Plugin settings
- ### Knowledge packs
- ### Manifest
- ### Not allowed in a plugin
- ## Route A: Hub
- ## Route B: external layer
- ## Doing both
- ## For your players
- ## Checklist

### `docs/modding/WORKFLOW_ACTIONS.md`

- # SkyrimNet Action Creation Workflow
- ## What Are Actions?
- ## PHASE 1: Discovery - Understanding the Mod
- ### Step 1.1: Identify the Target Mod
- ### Step 1.2: Check for Source Code in Workspace
- ### Step 1.3: Find the Mod's Plugin
- ### Step 1.4: Find the Mod's Quests (MCP - Source of Truth)
- ## PHASE 2: Script Exploration - Finding Callable Functions
- ### Step 2.1: Get Scripts on the Quest (MCP)
- ### Step 2.2: Get Available Functions via MCP (CRITICAL - Source of Truth)
- ### Step 2.3: Analyze Functions for Action Potential
- ### Step 2.4: Check Script Properties (Optional)
- ### Step 2.5: Present Findings to User
- ## PHASE 3: Eligibility Design
- ### Step 3.1: Understand Eligibility Requirements
- ### Step 3.2: Find Available Decorators
- ### Step 3.3: Find Faction/Global IDs (if needed)
- ## PHASE 4: Build the Action
- ### Step 4.1: Map Function Parameters
- ### Step 4.2: Write the Description (IMPORTANT)
- ### Step 4.3: Construct YAML Structure
- ### Step 4.4: Eligibility Rule Logic
- ### Step 4.5: Actor Reference Values
- ## PHASE 5: Validation (REQUIRED)
- ### Step 5.1: Validate with MCP

### `docs/modding/WORKFLOW_MOD_INTEGRATION.md`

- # SkyrimNet Mod Integration Workflow
- ## Overview
- ## Key Principle: Source Code vs MCP
- ## PHASE 1: Mod Discovery and Understanding
- ### Step 1.1: Gather Mod Information
- ### Step 1.2: Check for Source Code in Workspace
- ### Step 1.3: Identify the Mod's Plugin
- ### Step 1.4: Explore Mod Data via MCP (Source of Truth)
- ### Step 1.5: Check Live Events
- ### Step 1.6: Explore Quest Scripts via MCP (for actions)
- ### Step 1.7: Present Findings to User
- ## PHASE 2: Determine Integration Scope
- ### Step 2.1: Integration Decision Matrix
- ### Step 2.2: Prioritize Integration Points
- ### Step 2.3: Confirm Scope with User
- ## PHASE 3: Create Triggers (if applicable)
- ### Step 3.1: Identify Trigger Candidates
- ### Step 3.2: For Each Trigger
- ### Step 3.3: Trigger Naming Convention
- ## PHASE 4: Create Actions (if applicable)
- ### Step 4.1: Identify Action Candidates
- ### Step 4.2: For Each Action
- ### Step 4.3: Action Naming Convention
- ## PHASE 5: Create Prompts (if applicable)
- ### Step 5.1: Identify Prompt Candidates

### `docs/modding/WORKFLOW_PROMPTS.md`

- # SkyrimNet Prompt Creation Workflow
- ## What Are Prompts?
- ## PHASE 1: Discovery - Understanding the Goal
- ### Step 1.1: Clarify What's Needed
- ### Step 1.2: Check Source Code (if mod-related)
- ### Step 1.3: Determine Prompt Type
- ### Step 1.4: Explore Existing Prompts
- ## PHASE 2: Decorator Discovery - Finding Available Functions
- ### Step 2.1: Query Available Decorators via MCP (CRITICAL - Source of Truth)
- ### Step 2.2: Key Decorator Categories
- ### Step 2.3: The Core `decnpc()` Decorator
- ## PHASE 3: Template Syntax Reference
- ### Step 3.1: Inja Basics
- ### Step 3.2: Conditionals
- ### Step 3.3: Loops
- ### Step 3.4: Variable Assignment
- ### Step 3.5: Built-in Functions
- ### Step 3.6: Whitespace Control
- ### Step 3.7: Important Inja Limitations
- ## PHASE 4: Style and Best Practices (CRITICAL)
- ### Step 4.1: Actor References - ALWAYS Use `decnpc()`
- ### Step 4.2: Variable Naming - Be Specific
- ### Step 4.3: Pronoun Usage
- ### Step 4.4: Section Markers (Main Prompts Only)
- ### Step 4.5: Indentation and Whitespace

### `docs/modding/WORKFLOW_TRIGGERS.md`

- # SkyrimNet Trigger Creation Workflow
- ## What Are Triggers?
- ## PHASE 1: Discovery - Understanding What the User Wants
- ### Step 1.1: Clarify the Goal
- ### Step 1.2: Check Source Code (if mod-related)
- ### Step 1.3: Identify the Event Source
- ## PHASE 2: Event Exploration - Finding the Right Event
- ### Step 2.1: Query Live Events via MCP (REQUIRED - Source of Truth)
- ### Step 2.2: Analyze Event Structure
- ### Step 2.3: Present Findings to User
- ## PHASE 3: Response Design
- ### Step 3.1: Choose Response Type
- ### Step 3.2: Choose Audience
- ### Step 3.3: Design Content Template
- ## PHASE 4: Build the Trigger
- ### Step 4.1: Construct YAML Structure
- ### Step 4.2: Schema Condition Operators
- ## PHASE 5: Validation (REQUIRED)
- ### Step 5.1: Validate with MCP
- ### Step 5.2: Review with User
- ## Event Type Reference
- ## Complete Examples
- ### Example: Mod Event Trigger
- ### Example: Notification Trigger
- ### Example: Spell Cast with Narration

### `docs/modding/prompt-file-syntax.md`

- # 🧾 Prompt Syntax Reference (Inja Template Syntax)
- ## 🔧 Expressions (`{{ ... }}`)
- ## 💬 Comments (`{# ... #}`)
- ## 🧠 Control Flow: Statements (`{% ... %}`)
- ### 🔁 Loops
- ### 🔀 Conditionals
- ### 🧱 Assignments
- ### 📎 Includes
- ## 🧬 Functions
- ## 🧬 Template Inheritance
- ## 🧼 Whitespace Control
- ### Global config:
- ### Manual trim with `-`:
- ## 💬 Comments

### `docs/modding/prompts-and-decorators.md`

- # Prompts in Skyrimnet
- ## Character Bio
- ## System Head
- ## Decorators
- ## Creating Custom Decorators

# Related

- [Agent prompt entrypoints](/prompts/entrypoints.md) — The prompts workflow guide documents how entrypoints and modules compose.
- [Filter content YAMLs](/content/filters.md) — Shipped action YAMLs exemplify the content roots described in the guides.
- [Spriggit export pipeline](/esp/spriggit-pipeline.md) — Mod integration and serialization workflows connect to the Spriggit export.

# Citations

All 8 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
