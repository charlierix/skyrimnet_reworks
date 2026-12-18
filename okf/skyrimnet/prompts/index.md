# Prompts

14 concepts in prompts

- [Auxiliary submodule prompts](./aux-modules.md) — Auxiliary prompt modules: dev/mcm_test plus single-file submodules (guidelines, cache_split, dev).
- [Character bio assembly modules](./character-bio.md) — Numbered modules (0010 header ... 9990 speech style) assembling full character bios: summary, background, personality, appearance, equipment, skills, relationships, memories.
- [Decision prompt modules](./decisions.md) — Modules steering decision points inside agent flows.
- [Agent prompt entrypoints](./entrypoints.md) — Top-level Jinja .prompt entrypoints driving dialogue responses, player dialogue/thoughts, NPC thoughts, diaries, gamemaster scene planning and action selection, agent chats, profile updates, STT hints and warmup.
- [Prompt evaluation suite](./eval-suite.md) — Evaluation prompts exercising character dialogue and behavior quality.
- [Memory prompt modules](./memory-modules.md) — Modules formatting memory recall and memory write operations.
- [Misc prompt modules](./misc-modules.md) — Remaining prompt support dirs: web, target_selectors, documentation.
- [Omnisight scene-perception prompts](./omnisight.md) — Scene-awareness prompt modules: shared omnisight components plus per-domain generators (actor, item, location, outfit, furniture, default, scene).
- [Shared prompt components & helpers](./shared-components.md) — Reusable Jinja building blocks extended or included by entrypoints: components/ (incl. context components) and helpers/.
- [System-head modules](./system-head.md) — System-message header modules (caching-optimized) prepended to rendered prompts.
- [Test decorator modules](./test-decorators.md) — Prompt-side decorator harness modules used for testing prompt composition.
- [Prompt transformers](./transformers.md) — Modules transforming request context before prompt rendering.
- [Translation tables](./translation-tables.md) — CSV translation tables for generic and unique SkyrimNet strings.
- [User final-instruction modules](./user-final-instructions.md) — Modules injecting the user's final custom instructions into prompt assemblies.
