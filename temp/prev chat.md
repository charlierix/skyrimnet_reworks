# prompt

ok, so do I need to rebuild and deploy?  is the prompt in dialogue response still needed?

why is 0350_reworks_empowered under `Submodule: character_bio`


# response

**Short answers: no rebuild needed, the hand block is now hurting more than helping, and 0350 is there because that's where the engine renders "who this NPC is."**

## 1. Do I need to rebuild and deploy?

**No.** Nothing game-facing changed since the deploy that produced your last log — the only edits since were `BUILD.md` text (instructions for the CK machine) and the kit zip packaging. The VR machine already has:
- `reworks.yaml` — *proven registered* (`Cached action 'REWorks'`, listed in the footer + teaching block)
- the fixed EncHare `.psc`
- the 0350 bio line (rendered for Laurel) — wait, that rendered for Laurel with `npc.UUID` correct

What's next is **just a retest**, not a rebuild. The test that matters now:

1. Say something that makes the follower commit to an ability *now*.
2. The model's reply should end with: **`ACTION: REWorks PARAMS: {"intent": "summon a rabbit beside you"}`** (one line)
3. Watch SkyrimNet.log for the drill-down line — precedent: `Action 'Furniture' is a sub-category, drilling down into 'SA_FURNITURE'` → you're looking for `drilling down into 'REWORKS_FOLLOWERS'` or similar, then `SpawnRabbit` being picked in that second step.
4. If the drill-down fires but SpawnRabbit isn't offered there → the next one-line fix is removing `isShortLived: true` from `spawnrabbit.yaml` (no shipped SeverActions action uses it; effect undocumented). That's a single-file copy + dashboard reload, still no rebuild.

## 2. Is the hand block still needed?

**As currently written — retire it or rewrite it.** Your log shows it taught the model to fire `ACTION: SpawnRabbit` directly, which the engine *must* refuse while SpawnRabbit is nested (the offer list carries the category, never the child — proven by your footer omitting every SeverActions child). Two options:

- **Cleanest: delete the block entirely.** The native machinery now covers everything — the footer lists `REWorks`, the `## Actions Available` block teaches the category-with-intent format (`"REQUIRED for categories"` is literally in the native teaching text), and the drill-down prompt gets `intent` from your `PARAMS`. Nothing unique left for the hand block to do, and it removes the duplicated-heading / casing risks that caused the render warnings.
- **If you want to keep it**, it must teach the *category* invocation, not the child — single line: `ACTION: REWorks PARAMS: {"intent": "..."}`, and it must use `npc.UUID` (your `characters/laurel_009` override still has lowercase — that's the source of the log's `npc.uuid not found` warnings, not our shipped file).

My recommendation: **delete it.** The native path just proved itself end-to-end in your own log; the hand block's remaining effect is to override the correct category teaching with the invalid child token.

## 3. Why is `0350_reworks_empowered` under `character_bio`?

That folder is the engine's render point for **who the NPC is** — every numbered `.prompt` file in `submodules/character_bio/` gets combined into the bio SkyrimNet builds for each actor when composing their dialogue context. It's deliberately *not* part of `dialogue_response` — it's the stable identity text that lives with the character across all their conversation, not per-turn instruction.

Concretely for our file:

| Aspect | Why it's `character_bio` |
|---|---|
| Content | One identity line: "Granted by Sybil: rare abilities the two of them share in private…" — describes the person, not a command |
| Gating | `is_in_npc_group(npc.UUID, "REWorksEmpowered")` — only group members get the line in their bio at all |
| Number `0350` | Slots after the base 0000–0349 range SkyrimNet and other mods already use; keeps our insertion point stable for future kit files |
| Where it shows up | In the rendered bio block (the same text layer as personality/background), inside the `[ cache ]` system region — so it's also prompt-cached, costing ~nothing per turn |

It's not redundant with the abilities teaching — it's the *awareness layer* ("I have these") living in identity, while the invocation rules live in the native teaching block and the drill-down prompt. If after your next test the drill-down works, you'll have three independent layers doing their jobs: footer lists the category, teaching block explains the format, bio line primes the identity.






