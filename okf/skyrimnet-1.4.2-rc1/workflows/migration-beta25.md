---
type: Workflow
title: "Migrating Content to Beta 25"
description: "The Beta 25 (0.25.0) content-library migration: loose prompts/, config/triggers/ and config/actions/ folders stop being read and content ships as plugin folders with a manifest, via the dashboard (Hub) or the content-convert tool (external layer)."
resource: "docs/modding/MIGRATING_TO_BETA25.md"
tags: [workflow, migration, beta25, content-library, plugins, hub, external-layer]
timestamp: 2026-12-17T23:32:00Z
---

# Overview

Beta 25 changes how SkyrimNet content is delivered and where it lives; the **file formats do not change**. Until Beta 24, content was loose files under `Data/SKSE/Plugins/SkyrimNet/` in `prompts/`, `config/triggers/` and `config/actions/` — Beta 25 does not read those folders (leftover files are ignored, not deleted). Content is now delivered as a **plugin**: a folder with a `manifest.json` and the content files inside it.

This concept documents 2 member source files: the migration guide and the companion Claude agent command that automates its external-layer route with the kit's `content-convert` tool (see [content tools](/content-tools.md)).

# Member Files

| File | Role |
|---|---|
| `docs/modding/MIGRATING_TO_BETA25.md` | Full migration reference: what changed, file rules, manifest, Hub/external routes |
| `.claude/commands/migrate-beta25.md` | Claude Code agent command (`/migrate-beta25`) walking through a guided conversion |

# Fastest Path (TL;DR from the guide)

For most plugins the migration is done entirely in the dashboard:

1. Install Beta 25 with the old files still in the old folders.
2. **Plugins > Import Old Content**, tick the files, import. (Import renames trigger and action files to match their `name` field; knowledge packs need a re-export from Beta 25 first.)
3. **Plugins > My Plugins > New Plugin**, name it, tick the files, **Package**.
4. Either **Sign In** and **Publish** to the Hub, or copy `library/{author}.{slug}/` (manifest plus content folders) into the mod archive at `Data/SKSE/Plugins/SkyrimNet/external/{author}.{slug}/`.

# The Plugin Hub

The Hub is a community catalogue in the dashboard under **Plugins**: players install with one click, see updates, reorder priority, disable, roll back and uninstall. If two plugins provide the same file, the dashboard shows which wins and lets the player pick.

Author rules: publishing needs a fateless.ai account (username = author name; browsing and installing need none). Players choose when to apply updates, and uninstall removes exactly the shipped files. Player edits live in their own layer — updates never overwrite an edit and an edit never blocks an update. Bios, prompts, triggers and knowledge packs are reviewed automatically; plugins containing **actions are reviewed by a person** (actions call script functions in other mods). A **listing** is a Hub entry with no files linking to a mod page — for content that ships inside a mod that still wants a catalogue presence.

# Folder Layout on the Player's Machine

Under `Data/SKSE/Plugins/SkyrimNet/`:

| Folder | Contents |
|---|---|
| `library/` | Plugins installed from the Hub and local packages; written only by SkyrimNet — never ship into it |
| `external/` | Plugins shipped inside other mods (delivered by hand) |
| `overlay/` | The player's own dashboard edits |
| `saves/` | Per-playthrough character bios |

Priority, highest first: per-playthrough files, the player's edits, installed and external plugins in the player's chosen order (newly found external layers start at the top), SkyrimNet's shipped defaults.

# Migrating the Files

Plugin layout:

```
{author}.{slug}/
    manifest.json
    prompts/       same sub-folders as before
    triggers/
    actions/
    knowledge/
    settings/      your plugin's Settings page, if it has one
```

| Before | After |
|---|---|
| `prompts/**` | `prompts/**`, unchanged |
| `config/triggers/*.yaml` | `triggers/*.yaml` |
| `config/actions/*.yaml` | `actions/*.yaml` |
| `.sknpack` files | `knowledge/*.sknpack`, re-exported from Beta 25 |
| `config/plugins/{Name}/manifest.yaml` | `settings/{Name}.yaml`, unchanged format |

Prompts resolve as before: `prompts/characters/Lydia.prompt` is still the bio, `prompts/submodules/character_bio/0301_mymod.prompt` is still picked up as a submodule, and a file at the same path as a shipped one replaces it. Per-release roots are enumerated in [content roots](/references/content-roots.md).

## Trigger and action filenames

The filename must equal the in-file `name`, compared **case-insensitively**; letters, digits, `_` and `-` only; the part before the first dot is compared. Casing is the author's to keep — it is what the LLM sees (`givegold.yaml` carrying `name: GiveGold` is valid).

The import assistant names files by the lowercased name and rewrites `name` only when it carries characters a filename cannot: `Combat Banter` in `Banter2.yaml` becomes `combat_banter.yaml` with `name: Combat_Banter`; `name: Economy` in `cat_economy.yaml` keeps its name. Per-action `enabled`/`cooldown` settings are keyed by action name, so renames reset them for players who changed them (the dashboard lists affected actions). Extensions are exact and case-sensitive: `.yaml`, `.prompt`, `.sknpack` — `.yml` and `.YAML` are rejected.

## Plugin settings

A plugin with its own Settings page used to ship `config/plugins/{Name}/manifest.yaml`; ship `settings/{Name}.yaml` instead:

- **Keep the folder name**: `{Name}` is the config's name used by `Plugin_{Name}` on the settings page, `PublicGetPluginConfig("{Name}")` and the `SkyrimNet_OnPluginConfigSaved` event. Letters, digits, `_` and `-` only; anything else forces a rename — and your scripts with it.
- Player values stay in `config/plugins/{Name}/settings.yaml`, which the plugin never ships or replaces.
- The old path still works: if both exist, `settings/` wins and `SkyrimNet.log` warns the old one is ignored.
- Schema changes apply on the next content reload, no restart. `settings/` needs the SkyrimNet release that reads it — set `min_skyrimnet_version` to it. The `content-convert` tool moves the file; **Import Old Content does not** (a copy in a player's layer would hide updates).

# Steps (continued)

## Knowledge packs

World knowledge now has two kinds of entries:

- **Persistent packs** are `.sknpack` files delivered by plugins (or sitting in the player's overlay). They apply to every playthrough and carry a **Persistent** badge on the World Knowledge page. SkyrimNet projects each installed pack into a save's database when that save loads and again whenever content changes, and owns those rows: a pack update changes entries in place, and uninstalling or disabling the plugin removes or deactivates them. Players cannot edit these rows directly — they can turn individual entries off per playthrough, edit an entry for the current playthrough only (making a personal copy and deactivating yours), or edit it for all playthroughs (writing a copy of the pack into their overlay that shadows yours until they revert).
- **Save-specific entries** are rows the player creates on the World Knowledge page or the game generates. They belong to one save and are never shipped in a plugin.

Beta 25 packs carry a stable key per entry, letting an update change an entry in place without resetting the player's per-entry toggles. Packs exported before Beta 25 cannot be shipped in a plugin — convert by importing on the World Knowledge page in Beta 25, then pressing **Export to Overlay**. Group names ship with the pack; membership stays per playthrough.

## Manifest

```json
{
  "id": "yourname.your-plugin",
  "type": "bundle",
  "title": "Your Plugin",
  "tagline": "One sentence for the browse card.",
  "description": "Longer description. Markdown allowed.",
  "author": "yourname",
  "tags": ["followers", "dialogue"],
  "nsfw": false,
  "icon": "sparkles",
  "version": "1.0.0",
  "min_skyrimnet_version": "0.25.0"
}
```

- `id` is `author.slug`: lowercase, letters, digits, `_`, `-`, one dot between the halves; the folder name must equal the id; `skyrimnet` and `skyrimnet-*` are reserved authors.
- `version` is strict semver (`1.0.0`, not `1.0` or `v1.0.0`); bump it whenever files change — it offers players the update and decides which copy wins.
- `min_skyrimnet_version`: the dashboard stamps it at publish. For an external layer it is informational — write the version you tested against; on the Hub a player on an older build gets the plugin installed but disabled, with a message.
- `mods` (optional): `[{ "name": "My Follower", "file": "MyFollower.esp", "required": true }]` — missing mods warn at install, never block.
- `image` (optional, Hub only): one PNG/JPEG cover beside `manifest.json` (`cover.png`, 16:9 such as 1280×720 or 1920×1080, 640–2048 px wide, at most 5 MB) shown on the hub site, in the in-game browse view and on the plugin's Discord thread; reviewed with the submission and never installed with the plugin, so an external layer has no use for it.

Packaging and publishing from the dashboard writes this file for you.

## Not allowed in a plugin

- Per-playthrough bios (`prompts/_saves/**`) — players carry them over with the import assistant.
- Generated bios (`characters/dynamic/**`, `*.dynamic.prompt`) — SkyrimNet regenerates them.
- Anything outside the four content folders.
- Non-ASCII file or folder names.

## Route A: Hub

Requires Beta 25 with Skyrim running. 1) Get files into the overlay: **Plugins > Import Old Content** (rename rules applied automatically, files identical to shipped content skipped, nothing moved or deleted) or create them in the dashboard editors. 2) **Package** via **Plugins > My Plugins > New Plugin** — title, author, version, tick files, Package; the files move into a local plugin at the top of the priority order, editable in place via **Manage**. 3) **Publish**: sign in, Publish on the plugin's row, fill metadata; every file is validated first, and action plugins additionally ask which mod each action calls into plus an in-game test attestation. 4) **Review**: submissions sit on the **Submissions** tab; automatic review takes minutes for non-action plugins; rejections say why on the row.

Updates: **Manage** the local plugin (files and version), then **Publish** again — a version bump is required when any file changed. **Edit** on a published plugin changes only its Hub listing, not its files.

## Route B: external layer

Ship the plugin folder inside the mod archive at `Data/SKSE/Plugins/SkyrimNet/external/{author}.{slug}/`. SkyrimNet registers it at start-up, enabled, at the top of the priority order, listed under Installed Plugins with an **External** badge; removing the mod removes it from play, and disabling the mod keeps the player's settings until it returns.

- The folder name must equal the manifest `id`, or the folder is rejected with a visible error.
- Same file rules as the Hub; a file breaking them is skipped with a warning (visible in `SkyrimNet.log`) and the rest loads.
- SkyrimNet never writes inside `external/` — player edits go to their overlay. Updates are your mod updates; bump `version` when files change.
- Build the folder by packaging in the dashboard (Route A steps 1–2) and copying `manifest.json` plus content folders out of `library/{author}.{slug}/`, or by writing the manifest by hand — the `/migrate-beta25` agent command automates this with `content-convert` (below, and see [content tools](/content-tools.md)).
- Check a build: install the archive, confirm the plugin appears under Installed Plugins.

## Agent command: /migrate-beta25 (the .claude command)

The kit ships a Claude Code command automating Route B. The mechanical transform is **not** the agent's job — `content-convert` applies the naming, path, extension and manifest rules, and a hand-migration will disagree with the installer. The agent's judgment is finding the tree, authoring the manifest fields, reading the report back. Run from the unpacked kit (tool and guide sit beside it); headless — no game, no content library.

```
content-convert <src-tree> <out-dir> --target-version <semver> --manifest <fields.json>
                [--base-tree <dir>] [--fingerprints <dir>]
```

- `<src-tree>`: the directory holding the mod's `config/` and `prompts/` folders (confirm with the author before converting — the tool only reads it, but converting the wrong tree wastes their review).
- `<out-dir>`: a **staging** directory you create; never a live `external/`.
- `--base-tree`: the installed `plugins/skyrimnet/base/` — files byte-identical to what SkyrimNet ships are skipped.
- `--fingerprints`: the installed `SKSE/Plugins/SkyrimNet/` holding `legacy-fingerprints.json` — content SkyrimNet used to ship is skipped the same way.
- Exit code 0 = every file converted and the manifest passed the same identity gate installing applies. Anything else = incomplete layer: relay the printed issues and orphaned action settings verbatim and work through them with the author — do not hand-write rejected files into the output. Orphaned action settings are expected on any rename, not a failure: they list the per-action enable/cooldown settings to re-apply after install.

Steps: (1) find the loose tree (`SkyrimNet/config` + `SkyrimNet/prompts`, usually under `SKSE/Plugins/SkyrimNet/` in the mod's install). (2) Author `manifest-input.json` next to the staging dir — `id`, `title`, `tagline`, `description`, `version`, `author`, `nsfw`, `tags`, `mods[]`; ask the author for the display fields, they are theirs; read the ESP file name off the plugin rather than guessing from the display name. (3) Convert with `--target-version` at the SkyrimNet version the author targets (raise it if `settings/` is used). (4) Report: the layer goes into the mod as `SKSE/Plugins/SkyrimNet/external/{id}/` (directory name = plugin id); list every `renamed: <source> -> <destination>` — external references to those action names need the same update; list orphaned action settings; if a settings schema moved, it is now `settings/{Name}.yaml` — tell the author to drop the old `config/plugins/{Name}/manifest.yaml` from the archive and that `settings/` needs the release that reads it. Then point them at the Hub: the converted layer is already a valid Hub bundle (same manifest and shape), so publishing later costs nothing extra.

## Doing both

One active copy per plugin id: higher version wins; on a tie a local copy wins, then the external copy over the Hub copy. Keep the id identical on both routes. A common setup: the plugin inside the mod, the same plugin on the Hub, and a listing pointing at the mod page.

# For Your Players (worth putting in the mod description)

- Old files in the old folders are untouched but no longer read.
- Install the plugin from the Hub, or update the mod if it now ships the plugin.
- **Plugins > Import Old Content** copies old files into the player's own layer — for their personal tweaks and per-playthrough bios, not for your content: an imported copy hides every later update of yours.
- Renamed actions need their enabled and cooldown settings set again, once.
- Modpacks must not include `library/`, `overlay/`, `saves/` or `content-registry.json` — those are per-player state; ship curated content as an external layer.

# Checklist (from the guide)

Files moved into the plugin layout (`config/` prefix dropped) → trigger and action filenames equal their in-file `name` (case-insensitively; casing kept) → extensions exactly `.prompt` / `.yaml` / `.sknpack` → knowledge packs re-exported from Beta 25 → settings schema moved to `settings/{Name}.yaml` with `{Name}` equal to the old folder → no per-playthrough or generated bios → `manifest.json` with valid `id`, semver `version`, `min_skyrimnet_version` → folder name equals `id` (external layers) → plugin appears under Installed Plugins with no skipped files in the log → mod page updated. The trigger/action/prompt references are unchanged: `WORKFLOW_TRIGGERS.md`, `WORKFLOW_ACTIONS.md`, `WORKFLOW_PROMPTS.md`.

# Cross-links

- The automating tool and its validate counterpart: [content tools](/content-tools.md).
- Per-release content roots the guide references: [content roots](/references/content-roots.md).
- Unchanged content references: [actions](/workflows/actions.md), [triggers](/workflows/triggers.md), [prompts](/workflows/prompts.md).

# Citations

[1] `docs/modding/MIGRATING_TO_BETA25.md` — TL;DR, plugin hub, player folder layout, migration table, filename rules, settings, knowledge packs, manifest, Route A/B, doing both, player notes, checklist.
[2] `.claude/commands/migrate-beta25.md` — `/migrate-beta25` agent command; `content-convert` CLI contract; manifest authoring; report contents.
