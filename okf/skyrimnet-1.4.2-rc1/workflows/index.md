# Workflows

5 concepts in workflows

- [Action Creation Workflow](./actions.md) — Interactive five-phase workflow for creating SkyrimNet actions: YAML files that map LLM-chosen NPC behaviors to Papyrus quest-script functions, verified live through MCP.
- [Migrating Content to Beta 25](./migration-beta25.md) — The Beta 25 (0.25.0) content-library migration: loose prompts/, config/triggers/ and config/actions/ folders stop being read and content ships as plugin folders with a manifest, via the dashboard (Hub) or the content-convert tool (external layer).
- [Mod Integration Workflow](./mod-integration.md) — End-to-end workflow for integrating a Skyrim mod with SkyrimNet: discovering what a mod exposes via MCP, deciding the trigger/action/prompt scope, creating and validating the content, and testing the complete integration.
- [Prompt Creation Workflow](./prompts.md) — Interactive seven-phase workflow for creating or modifying SkyrimNet prompt templates: Inja-syntax .prompt files that control how AI generates dialogue, thoughts and other content, with decorator access to live game state.
- [Trigger Creation Workflow](./triggers.md) — Interactive five-phase workflow for creating SkyrimNet triggers: YAML files that watch game events, filter them with schema conditions and generate thoughts, narration, diary entries, bio updates, virtual-NPC toggles or voice effects.
