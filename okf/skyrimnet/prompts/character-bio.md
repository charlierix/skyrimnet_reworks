---
type: Prompt modules
title: "Character bio assembly modules"
description: "Numbered modules (0010 header ... 9990 speech style) assembling full character bios: summary, background, personality, appearance, equipment, skills, relationships, memories."
resource: "plugins/skyrimnet/base/prompts/submodules/character_bio/0010_header.prompt"
tags: [prompts, characters]
timestamp: 2026-11-24T17:46:12Z
---

# Overview

Numbered modules (0010 header ... 9990 speech style) assembling full character bios: summary, background, personality, appearance, equipment, skills, relationships, memories. This concept documents 18 member source file(s): Prompt Modules (18).

# Member Files

## Prompt Modules

| File | Render gate | Summary |
|---|---|---|
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0010_header.prompt` | _split | Handle the header based on render mode. "stable" is the part of the profile that does not change turn to tu... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0050_physical_activity.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0100_summary.prompt` | suppress_host_persona and _profile | entity_led: the host's summary becomes a factual note about the vessel. The entity must know whose face and... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0130_world_knowledge.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0200_background.prompt` | render_mode == "bio_background" or (_profile and not suppress_host_persona) | Suppressed in the self-bio when a linked entity fully wears this body (entity_led): the host's life story i... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0300_personality.prompt` | render_mode == "bio_personality" or (_profile and not suppress_host_persona) | suppress_host_persona: when a linked virtual entity fully wears this body (entity_led), the body's own pers... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0310_interject_summary.prompt` | render_mode == "interject_inline" or render_mode == "bio_interject_summary" o... | Suppressed in the full bio for a body fully worn by a linked entity (entity_led). The interjection-decision... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0320_aspirations.prompt` | render_mode == "bio_aspirations" or (_profile and not suppress_host_persona) | Suppressed for a body fully worn by a linked entity (entity_led); the "bio_aspirations" pull that lends the... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0400_appearance.prompt` | _profile or render_mode == "dialogue_target" or render_mode == "bio_appearance" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0410_equipment.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transfo... | With an outfit description, other armor is listed by name only; weapons, shields, amulets and rings are not... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0500_skills.prompt` | _profile or render_mode == "bio_skills" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0600_relationships.prompt` | _profile or render_mode == "bio_relationships" | Travel history is auto-generated context, not part of the authored bio block — keep it out of the single-bl... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0610_party_quests.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/0700_occupation.prompt` | render_mode == "bio_occupation" or _profile | At entity_led the body's trade is still useful (the entity has to keep up appearances in her shop), but it... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/7000_memories_and_progression.prompt` | _profile or render_mode == "bio_long_term_memories" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/7050_identity_links.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | Unity language must scale with dominance: under host_led the entity does NOT author the body's words, so "e... |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/7100_memories.prompt` | render_mode == "full" or render_mode == "thoughts" or render_mode == "transform" | - |
| `plugins/skyrimnet/base/prompts/submodules/character_bio/9990_speech_style.prompt` | render_mode == "speech_style" and not suppress_host_persona | Suppressed when a linked entity fully wears this body (entity_led): the host's manner of speech is dropped... |

# Related

- [Agent prompt entrypoints](/prompts/entrypoints.md) — Entrypoint prompts embed the bios assembled here.

# Citations

All 18 member files listed above resolve under the bundle source tree `sources/SkyrimNet-GamePlugin-1.3.1-rc1` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
