# Api

3 concepts in api

- [Actor, World & LLM Services API](./actor-world-services.md) — Identity and world services around the query API: FormID/UUID mapping, actor names and bios, busy state, save identity, plugin configuration, custom LLM prompts and decision requests, named places, the package-contract probe, dynamic profile updates, actor succession, virtual-participant speech control and quest leads.
- [Core, Action & Event Registration API (v2+)](./core-registration.md) — Native C++ entry points for binding an SKSE plugin to SkyrimNet: loading, version probing, C++ action and subcategory registration, decorators (value, UUID and multi-argument), event schemas and event callbacks, and the two event emitters.
- [Memory, Diary & Data Query API](./data-queries.md) — Read and write access to SkyrimNet state from a native plugin: memory and diary queries with typed filter structs, event/dialogue/engagement reads, memory and diary creation and edits, world-knowledge CRUD, timeline state and async text embeddings.
