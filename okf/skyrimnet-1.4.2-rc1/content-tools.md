---
type: Tooling
title: "Content Convert & Validate Tools"
description: "The two headless Windows CLI executables shipped in tools/ of the developer kit: content-convert ports a Beta 24 loose-file tree to the Beta 25 content-library layout, and content-validate loads a plugin the way the game loads it and reports what would fail before you submit it."
resource: "tools/content-convert.exe"
tags: [tooling, cli, beta25, migration, validation]
timestamp: 2026-12-17T23:42:00Z
---

# Overview

The kit's `tools/` folder ships two command-line tools. They run headless — no game, no SkyrimNet install, nothing to configure — and any of them run with no arguments prints its usage. They let a mod author prepare and check a Beta 25 content plugin entirely outside the game (see [migrating content to Beta 25](/workflows/migration-beta25.md) and [content roots](/references/content-roots.md)).

Both files are Windows PE executables. This concept documents their purpose and interface from the kit's documentation — no disassembly was performed.

# Member Files

| File | Size | Purpose (from README.txt) |
|---|---|---|
| `tools/content-convert.exe` | 39,616,512 B (~37.8 MB) | Ports a Beta 24 loose-file tree to the Beta 25 content-library layout, ready to ship as an external layer or publish to the Hub |
| `tools/content-validate.exe` | 40,579,072 B (~38.7 MB) | Loads a plugin the way the game loads it and reports what would fail, before you submit it |

# content-convert

Invoked by the kit's `/migrate-beta25` agent command:

```
content-convert <src-tree> <out-dir> --target-version <semver> --manifest <fields.json>
                [--base-tree <dir>] [--fingerprints <dir>]
```

| Argument | Meaning |
|----------|---------|
| `<src-tree>` | The directory holding the mod's `config/` and `prompts/` folders; the tool only ever reads it |
| `<out-dir>` | A **staging** directory you create — never point it at a live `external/` |
| `--target-version <semver>` | The SkyrimNet version the author targets; raise it if the plugin ships `settings/`, which needs the release that reads it |
| `--manifest <fields.json>` | Manifest fields (id, title, tagline, description, version, author, nsfw, tags, mods[]); the display fields belong to the author |
| `--base-tree <dir>` | The installed `plugins/skyrimnet/base/`; files byte-identical to what SkyrimNet ships are skipped instead of shipped again |
| `--fingerprints <dir>` | The installed `SKSE/Plugins/SkyrimNet/` directory holding `legacy-fingerprints.json`; content SkyrimNet used to ship is skipped the same way |

Behaviour, from the agent command that drives it:

- The tool applies the migration's naming, path, extension and manifest rules — a hand-migration will disagree with the installer sooner or later.
- It moves a plugin settings schema to `settings/{Name}.yaml` (as the migration guide notes, *"The `content-convert` tool moves the file for you"* — the in-dashboard **Import Old Content** does not).
- **Exit code 0** means every file converted and the manifest passed the same identity gate installing a plugin applies. Anything else means the layer is incomplete: relay the printed issues and orphaned action settings verbatim and work through them with the author — do not hand-write rejected files into the output.
- **Orphaned action settings are expected on any rename, not a failure**: they tell the author which per-action enable/cooldown settings to re-apply once the pack is installed.
- The converted layer is already a valid Hub bundle — the same `manifest.json` and the same directory shape — so publishing later costs the author nothing extra.

A typical run (from the agent command):

```
content-convert <src-tree> <staging-dir> --target-version 0.25.0 \\
  --manifest manifest-input.json \\
  --base-tree "<install>/plugins/skyrimnet/base" \\
  --fingerprints "<install>/SKSE/Plugins/SkyrimNet"
```

# content-validate

Loads a plugin the way the game loads it and reports what would fail, **before you submit it**. Run it headless with no arguments for its usage.

Use it as a pre-shipment check before Route B external-layer packaging or a Hub publish; the content rules that govern plugin files are collected in [content roots](/references/content-roots.md) and [migrating content to Beta 25](/workflows/migration-beta25.md). Beyond the README purpose above, the kit's text docs do not document this tool in more depth — consult its own usage output for flags.

# Cross-links

- Migration guide these tools implement: [migrating content to Beta 25](/workflows/migration-beta25.md).
- File and identity rules a converted plugin must satisfy: [content roots](/references/content-roots.md).
- Kit orientation and tool listing: [SkyrimNet 1.4.2-rc1 Developer Kit](/overview.md).

# Citations

[1] `README.txt` — folder map (`tools/` headless CLI tools) and "Tools in this release" purpose lines for both executables.
[2] `.claude/commands/migrate-beta25.md` — `content-convert` CLI contract, skip options, exit-code semantics, orphaned-action-settings expectation, report contents.
[3] `docs/modding/MIGRATING_TO_BETA25.md` — settings-file move by `content-convert`; Route B packaging flow the tools support.
