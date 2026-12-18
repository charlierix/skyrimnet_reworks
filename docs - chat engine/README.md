# docs - chat engine

Design notes for a **standalone chat engine derived from the way SkyrimNet / SeverActions work** — the conversation, memory and bios machinery — decoupled from any game and rebuilt as a general chat service.

## Intent

SkyrimNet (and its SeverActions action pack) already solve the hard parts of character chat:

- streaming replies straight into TTS as the model writes,
- per-character context assembled from hand-written first-person bios, gated prompt modules and live state,
- memory recalled by meaning with importance and decay, plus diaries,
- model routing so the smart model writes dialogue while cheap models pick actions and run background calls.

The idea here is to keep that *way of working* and make it standalone: type or speak to a character, get a streamed in-character reply, and the character remembers — no Skyrim, no Papyrus, no SKSE. Pieces are documented at a high level so we can decide what to carry over, what to adapt (actions become tool calls; render gates become context providers) and what to drop, refining the docs as the design matures.

The engine design lives here; nothing is implemented yet.

## What's in this folder

| Doc | What it covers |
|---|---|
| [chat-engine-overview.md](chat-engine-overview.md) | High-level architecture of the derived engine: the chat pipeline, context assembly, bios and memory blocks, with mermaid diagrams. Includes the NightCityNet relatedness verdict (it is related: NightCityNet ships SkyrimNet's engine binary for STT/VAD/LLM plumbing). |

## Sources

- `okf/skyrimnet/` — knowledge bundle built from the SkyrimNet Game Plugin sources (beta 29.1).
- `okf/severactions/` — knowledge bundle for the SeverActions pack (4.7.0).
- `nightcitynet/` — NightCityNet 0.2.2 release (Cyberpunk 2077) and its `cyberpunk_docs` working notes.

Cite back to the okf concepts when a claim comes from them; mark anything new as an assumption until it is verified against source.
