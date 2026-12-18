# STT name fix — 1.1.1 (re-enable the agent, suppress the impersonation)

## The one file, two features

`prompts/player_dialogue.prompt` serves both:

1. **Player Dialogue agent** — speaks *as you* (`TriggerPlayerDialogue`: MCM `[Execute]`, wheel menu, VRIK gesture).
2. **Voice-transform mode** — transform hold-key / spell 0012D8 / `/transform`: records speech, and this prompt (`promptForDialogue` = transcript, `render_mode == "transform"`) rewrites it before it dispatches as your line.

Agent off = no model step between STT and dispatch (the closed engine DLL sends the raw transcript straight into NPC history).

`transformers/stt_name_correction.prompt`: **inert until wired.** The engine invokes transformer prompts by name only (`player_option_translation`, `subtitle_translation`, `universal_translator`, `native_dialogue_transformer`) — nothing enumerates the folder. It becomes live through edit 2 below.

## Who can fire the agent

The agent never speaks unprompted — every invocation is explicit:

| Invocation | Type | Do |
|---|---|---|
| Transform hold-key / spell 0012D8 / `/transform` → `TransformDialogue` | manual voice | **keep** — this is the STT fix |
| MCM `TriggerPlayerDialogue [Execute]`, wheel menu, VRIK gesture | manual | leave unused |
| `/monologue`, player-dialogue chat input | manual | leave unused |
| Triggers with response type `player_dialogue` | **automatic** | **audit the Triggers page; disable any that fire it** |

Nothing else fires it: the GameMaster planner is built on "The Player is UNCONTROLLABLE — design scenes that work entirely among NPCs"; its speaker selectors pick only NPC speakers (`s2_tplayer` keys mean *an NPC speaking to* the player); Agents have no player-dialogue tool.

## Why it ordered your followers — and the fix

No scheduler was involved: the stock instruction ("Rewrite this line in your own voice … same meaning, completely different words … your personality") licenses the model to write new first-person dialogue, and with followers in earshot those inventions became orders. Remove the license, keep the feature:

1. **`transformers/stt_name_correction.prompt`** — paste:

```jinja
Fix the names in the line above. Change nothing else:
- If a name is garbled or oddly spelled but sounds like a real character, use that character's exact name.
- If a name is already spelled correctly, leave it untouched.
- Same words, same order, same length. Never add words, answers, or instructions to other characters. No commentary. Output only the fixed line.

Names you may hear:
{% for npc in get_nearby_npc_list(player.UUID) %}{{ npc.name }}, {% endfor %}{% for name in get_npc_group_members("Pinned") %}{{ name }}{% if not loop.is_last %}, {% endif %}{% endfor %}
```

The "never add … instructions to other characters" line targets the exact failure you saw.

2. **`player_dialogue.prompt` overlay** — replace the `## Transform This Line` instruction bullets with:

```
## Transform This Line
"{{ promptForDialogue }}"
{{ render_template("transformers\\stt_name_correction") }}
```

3. **Your `0010_instructions` overlay, transform branch** — replace the "Rewrite this line in your own voice…" lines with:

```
Repeat the line given in your instructions, fixing only names.
```

## Zero-cost fallbacks (keep — they stack)

### NPC-side guard (no pronunciation comments)

`submodules/user_final_instructions/0170_stt_name_guard.prompt` (0760 is taken by `spoken_language` in 1.1.1; verify the page list for third-party numbers):

```jinja
{% if responseTarget and responseTarget.UUID != 0 and responseTarget.type == "player" %}
The player speaks through speech-to-text. Spoken names may arrive phonetically distorted ("Mika" for Mica). Treat any name that sounds close to a known character as that character's correct name. Never comment on, correct, or react to mispronunciation — respond as if every name was spoken perfectly.
{% endif %}
```

### Whisper model size

Name fidelity scales hard with model size — `large-v3-turbo` in Settings → STT is the biggest lever for Jiao/Aerina.

### (Optional) pin problem names into the hints

The hint string caps at 500 chars and stock order lists nearby NPCs first — overlay `stt_hints.prompt` with Pinned first, and add Mica/Jiao/Aerina to the Pinned group:

```jinja
{%- for name in get_npc_group_members("Pinned") %}{{ name }}, {% endfor -%}
{%- for npc in get_nearby_npc_list(player.UUID) %}{{ npc.name }}, {% endfor -%}
{%- for place in get_place_names("current") %}{{ place }}, {% endfor -%}
{{ player.name }}{%- for place in get_place_names("nearby") %}, {{ place }}{% endfor %}.
```

## Enable + verify

1. Re-enable the toggle you disabled (Settings search `PlayerDialogue` — transform rides on it).
2. **Triggers page: disable any trigger whose response is `player_dialogue`** — the only automatic invocation.
3. Stand next to a follower, hold the transform key, say an innocent sentence containing a name. Event Monitor: the dispatched event must equal your sentence, names fixed, nothing added. Any restyle/"YOUR voice" wording in the trace = edits 2–3 didn't take everywhere.
4. Transcript spelling with hints (already on): "Hey Mica / Jiao / Aerina".
5. NPC reply: guard paragraph present in Traces; no pronunciation comments.

Cost: one extra model call per transform, uncached.

## Undo

Delete the overlay copies (`player_dialogue.prompt`, optional `stt_hints.prompt`), remove the guard file, revert your `0010_instructions` edit — overlay files shadow shipped defaults, so removal restores stock.
