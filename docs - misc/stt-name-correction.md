# Voice input: fixing STT-mangled character names (Mica→"Mika", Jiao, Aerina…)

How-to doc for intercepting spoken names *before* they poison an NPC conversation, and for keeping NPCs from correcting the player's pronunciation. Authored 2026-11-15; evidence re-verified same day against `sources/SkyrimNet-GamePlugin-vbeta29.2`.

> **Superseded for wiring (2026-11-15):** live 1.1.1 findings in `stt-name-correction2.md` — `player_dialogue.prompt` is the player-dialogue agent (disabled by the user: it ordered followers around), `transformers/` files cannot be self-wired, and the working setup is the NPC-side guard + STT hints + whisper model size. Layer 0 / Layer 2 content here remains valid.

**Version-drift note (2026-11-15, live session):** the player's install runs ~two versions ahead of the v29.2 snapshot. Concrete values below — free slots, prompt filenames, settings keys, event-type strings — must be verified against the live dashboard. Confirmed live so far: `whisper.name_hints` is **on** in the player build, and slot `0760` under `user_final_instructions` is already occupied by a shipped segment. No speech-correction prompt ever shipped upstream — the guard is a **new file**, not an edit of an existing one.

## TL;DR

1. **STT name hints** (shipped as of v29.2) — already **on** in the player build; the runbook below measures how much it actually helps (the dev only claimed "worth a try").
2. **Repurpose the transform pass** to repair names only, before anything is dispatched. Locate it by content search for `promptForDialogue` on the Prompts page (the filename may differ in your version). This is the interception.
3. **Chain an NPC-side guard** as a numbered `user_final_instructions` segment — create a new file under a **free slot from your own version's listing** (`0760` was free in v29.2, occupied in the live build; take the next free number, e.g. `0790`).

## Why names break

Voice → STT → dispatched text. STT isn't trained on names like *Jiao*, so the transcript lands phonetically close but misspelled (`Mika` for `Mica`, `Feralda` for `Faralda`). The NPC then *reads* the misspelling and corrects you — even though you both pronounced it identically. Three damage points:

1. The immediate reply snarks about pronunciation ("It's Faralda, not Feralda you idiot!").
2. The mangled spelling enters history/memory and biases later replies (the developer's explicit warning: a prompt-only guard softens the snark but "it'll be in the history and hurt memory coherence").
3. Names get so mangled the conversation can't get off the ground.

Target selection is **not** the problem: the player-dialogue target selector receives a list of nearby NPCs to choose from, so it picks the right person no matter how badly the name comes out. All fixes below are about the *text* the NPC reads and writes.

| Layer | Where it acts | Extra LLM call | Keeps history clean? | Effort |
|---|---|---|---|---|
| 0 — Name hints | STT itself | none | yes | already on |
| 1 — Transform rewrite | between STT and dispatch | +1 per utterance | yes | edit one prompt |
| 2 — NPC-side guard | NPC reply prompt | none | no | add one new file |

## Layer 0 — name hints (shipped)

Beta29.2 implements the dev's Discord suggestion ("set the context parameter in STT requests with a list of NPC names"): `plugins/skyrimnet/base/prompts/stt_hints.prompt`.

- Rendered in the background (on cell change, else every 30 s) and **at every push-to-talk press**; the rendered list travels with each utterance to the STT service. Hosted services take it as their prompt; **local Whisper reads it as text heard just before the speech** (Whisper copies the style of what it reads — keep the default plain comma list).
- The list is: nearby NPC names, place names, your name, then **Pinned NPC-group members**, then nearby places.
- v29.2 held it to **500 characters**, cut at the last comma/period/semicolon that fits — verify the cap in your version; the practical consequence (crowded cells can cut the tail) holds either way.

**Live status:** on in the player build. Whether it rescues *Jiao/Aerina* is what step 1 of the runbook measures.

## Layer 1 — the interception: rewrite the utterance before dispatch

The **voice transform mode** is the dev-endorsed interception ("the first pass to smooth it out"). Flow: record → STT → the raw transcript is rewritten by the player-dialogue prompt → **only the rewritten line is dispatched**. Mangled names get repaired before any NPC sees them and before anything enters history.

Triggers (v29.2 wiring): the **Voice Transform hold-key** (`hotkeyVoiceDialogueTransform` in `skynet_Library.psc`), the bundled spell `skynet_VoiceInputTransformSpell` (0012D8), or the `/transform` chat prefix.

Stock behavior rewrites your line for roleplay ("Say this in YOUR voice—same meaning, completely different words"). Repurpose it to fix names only — exactly the Discord suggestion ("repurpose it to not transform for roleplay, and only fix things like this").

**Where to edit:** localhost:8080 → **Prompts** → locate the transform-pass prompt by **content search for `promptForDialogue`** (name may differ in your build). Dashboard edits are hot-reloaded and live in your overlay (`overlay/prompts/…`), shadowing the shipped file; delete the overlay copy to revert.

In that prompt's user message, find the block resembling (v29.2 wording; yours may drift):

```
## Transform This Line
"{{ promptForDialogue }}"
Say this in YOUR voice—same meaning, completely different words...
```

Replace the instruction lines (keep the `{{ promptForDialogue }}` quote and the file's surrounding structure) with:

```
## Transform This Line
"{{ promptForDialogue }}"
Replay this line exactly as spoken. One repair only — names:
- If a spoken name is garbled or oddly spelled but sounds like a real character's name, correct it to that character's exact name.
- If a spoken spelling already matches a real character exactly, leave it untouched.
- Nothing else changes: same words, same order, same tone, same length. No roleplay polish, no additions, no explanations, no commentary about the repair.

Names that may be spoken — correct toward these exact spellings when a spoken name sounds close:
{% for npc in get_nearby_npc_list(player.UUID) %}{{ npc.name }}, {% endfor %}{% for name in get_npc_group_members("Pinned") %}{{ name }}{% if not loop.is_last %}, {% endif %}{% endfor %}
```

(The names line is needed because the rewrite model only sees text — the STT context from Layer 0 doesn't reach it.)

**Costs, stated plainly (per the dev and `changelog.d/prompts-cache-layout.md`):**

- One extra model call per transformed utterance: "this comes with latency and cost, ofc".
- Edited prompts run **uncached** — slightly higher cost/time-to-first-word on this pass.
- The dev's slimming rule: **don't stuff full bios/memories into the repurposed transform**.
- Don't chase a purely programmatic "nearest name" fix: the dev rejected semantic-similarity auto-correcting ("Lyssia" close to "Lydia" without meaning Lydia — false positives). The LLM pass with the names list is the accepted solution.

## Layer 2 — NPC-side guard (create a numbered segment)

**Chaining mechanism:** every file in `prompts/submodules/user_final_instructions/` is concatenated in filename order; dialogue-bearing prompts render the folder as a subcomponent. Shipped numbers **vary by version** — read them off your own Prompts page, including entries from other installed plugins (SeverActions, OStimNet, AgencyEngine…). Take the first free number above the highest existing segment and below the recent-state tail (`8000_recent_state_changes` in v29.2 — verify the top entry's name in yours). In v29.2 `0750_embedded_actions` was pinned by the base plugin.

**Create the file in your overlay layer.** Two ways:

- If your Prompts page offers a **create/new-file** affordance, prefer it — it writes into the correct layer automatically.
- Otherwise create it on disk: find any shipped `user_final_instructions` segment by filename in your SkyrimNet data folder (its location reveals the `library/…` tree); the sibling **`overlay/`** folder at the same level is the player-edit layer. Create:

```
overlay/prompts/submodules/user_final_instructions/NNNN_speech_correction.prompt
```

Content (markdown only — no `[ system ]` markers in submodules; short on purpose):

```jinja
{# Speech-to-text name tolerance. Mirrors the shipped 0740 gate idiom so it renders
   only when an NPC replies to the player — silent for the player-side transform
   pass (where the speaker IS the player) and for NPC-to-NPC lines. The example
   spellings are illustrations of the failure mode, not a list to maintain. #}
{% if not is_player(npc.UUID) and exists("responseTarget") and is_player(responseTarget.UUID) %}
The player speaks through speech-to-text. Spoken names may arrive phonetically distorted ("Hildah" for Hulda, "Makaaal" for Mikael, "Feralda" for Faralda). Treat any name that sounds close to a real character as that character's correct name and respond to it naturally. NEVER comment on, correct, or react to the player's pronunciation — respond as if every name was spoken perfectly.
{% endif %}
```

The added `not is_player(npc.UUID)` (vs. only the responseTarget check) mirrors the shipped gate from `0740_quest_dialogue.prompt` and guarantees the guard never renders inside the player-side transform pass.

**Optional dynamic upgrade** for the angry-addressee case — insert after the first sentence:

```jinja
If the player's line contains a name that sounds like yours ("{{ decnpc(npc.UUID).name }}"), it is exactly you being addressed.
```

Gate behavior:

- **NPC replies to the player** (`dialogue_response`, transform pass NPC voices): fires.
- **NPC-to-NPC banter** and the player-side rewrite pass: silent.
- Tightening to spoken-input-only needs your version's real event-type string — capture it in runbook step 1 first.

This layer never fixes the text: it only damps the reaction. The mangled spelling still sits in history/memory — hence Layer 1 for the names you actually use.

## First-session live diagnosis (runbook)

Do these in order; each has an observable result:

1. **Capture the raw transcript.** Dashboard → Home (live event stream) or Event Monitor. Say "Hey Mica", "Hello Jiao", "Aerina?". Open the player-speech event: note the **event-type string** (v29.2 uses `dialogue_player_stt`) and the **exact transcript text**. With `name_hints` already on, this is the honest Layer-0 verdict for these names. If the transcript is still wrong → the transform rewrite is the primary fix, the guard is the backstop.
2. **Map your chain.** Prompts page → `submodules/user_final_instructions`: list every number present from all plugins. Pick your free slot per the Layer-2 rules.
3. **Create + load the guard file.** Create under the chosen slot (either method above). Confirm it appears on the Prompts page; if a new file doesn't list after a refresh, restart the game once — hot reload may only track edits of existing files in your build.
4. **Verify it renders.** Speak to the problem NPC; open that NPC's dialogue request in Traces / recent model requests and confirm the guard paragraph is inside the assembled prompt. Renders-but-still-snarky → strengthen the wording (use the dynamic-name upgrade). Doesn't render → capture what the trace shows and report back.
5. **Prove the transform flow.** Hold the Voice Transform key and say "Hey Jiao, what are you doing?" — the dispatched line in the event stream should be the rewritten text. Note the event type it dispatches as (transformed lines may carry a different type than raw STT lines). Then swap in the Layer-1 names-only block via the `promptForDialogue` content search.
6. **Acceptance gauntlet + report back.** Address Mica, Jiao and Aerina in one session; compare raw transcript → dispatched line → NPC reply.

**Report back (to fold into this doc):** (a) the full list of `user_final_instructions` numbers visible; (b) event-type strings for spoken vs. transformed lines; (c) whether the guard rendered in traces and whether any snark remains; (d) the actual transform-prompt filename in your build.

## Pitfalls

- Hints budget: v29.2 held the list to 500 chars, cut at the last separator — in crowded cells, group names fall off the tail. Re-measure via runbook step 1.
- No bios/memories into either paste block (token bloat on every utterance).
- Prompt-only guards dampen reactions; they don't repair text — the rewrite pass does.
- Slot collision: pick a number unused by ALL installed plugins — a collision shadows one of the files. Verify in the live listing, not in old docs.
- New file not hot-reloading → restart once before assuming failure.
- If hand-created overlay files never list at all, package a tiny local plugin instead (Content Library flow, `library/{author}.{slug}/prompts/…`); under `prompts/` the path is the identity.

## Evidence anchors

| Anchor | Finding |
|---|---|
| `plugins/skyrimnet/base/prompts/stt_hints.prompt` | STT name hints shipped in v29.2: rendered per PTT press / cell change; `STT.yaml name_hints` (on) vs `whisper.name_hints` (off by default in v29.2); 500-char budget; includes Pinned-group members |
| `docs/FEATURES.md` §Web dashboard at `localhost:8080` | "**Prompts**: edit any template, hot-reloaded"; searchable Settings; NPC Groups; Event Monitor; Traces |
| `docs/modding/prompts-and-decorators.md` | "shipped defaults under `library/skyrimnet.base/prompts`, your edits under `overlay/prompts`" |
| `docs/modding/CONTENT_ROOTS.md` | `prompts/` root: "the path is the identity" |
| `docs/modding/MIGRATING_TO_BETA25.md` | `overlay/` = "the player's own dashboard edits"; layering: highest layer providing a file wins |
| `plugins/skyrimnet/base/prompts/player_dialogue.prompt` | v29.2 transform-pass prompt: `## Transform This Line` on `promptForDialogue`; renders `render_subcomponent("user_final_instructions", "transform")` |
| `…/submodules/user_final_instructions/0740_quest_dialogue.prompt` | Shipped gate idiom `not is_player(npc.UUID) and exists("responseTarget") and is_player(responseTarget.UUID)` |
| `plugins/skyrimnet/base/manifest.json` | v29.2 base pins `0750_embedded_actions.prompt` |
| `changelog.d/prompts-cache-layout.md` | "Your own edits to these prompts keep their old layout and go uncached" |
| `Source/Scripts/skynet_Library.psc`, `skynet_VoiceInputTransform.psc`, spell `0012D8` | Voice transform trigger wiring |
| Discord thread (developer) | STT-context idea; "transform is a more complete solution"; history-poisoning warning on prompt-only guards; semantic auto-correct rejected |
| **Player build (live, ~2 versions ahead)** | `whisper.name_hints` on; `0760` occupied; no shipped speech-correction prompt — guard is a new file; event types/filenames pending runbook capture |
