---
type: Action set
title: "Economy Actions"
description: "Economy actions: buying and selling, gold transfers, debts, extortion and payments."
resource: "Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/addtodebt.yaml"
tags: [economy, gold, debt, trade]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Economy actions: buying and selling, gold transfers, debts, extortion and payments. This concept documents 12 member source file(s): SkyrimNet Action Configs (12).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/addtodebt.yaml` | AddToDebt | economy | "Use when the speaker adds a new charge to a tab this person already owes the... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/buyitem.yaml` | BuyItem | economy | "Use when the speaker buys items they have chosen, at a set price, from someo... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/collectpayment.yaml` | CollectPayment | economy | "Use when money owed to the speaker is paid now: a tab settled, a fee for a j... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/createdebt.yaml` | CreateDebt | economy | "Use when both sides agree in this exchange that one owes the other a set sum... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/createrecurringdebt.yaml` | CreateRecurringDebt | economy | "Use when both sides agree in this exchange to a payment that repeats on a sc... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/economy.yaml` | Economy | economy | "Category: money changing hands now: buying or selling, paying, tipping, rewa... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/extortgold.yaml` | ExtortGold | economy | Unregistered tags keep this action permanently ineligible (SkyrimNet ActionManager). Do... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/forgivedebt.yaml` | ForgiveDebt | economy | "Use when the speaker, who is owed money by this person, clearly cancels ever... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/givegold.yaml` | GiveGold | economy | "Use when the speaker hands coin to someone now, asked or of their own accord... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/reducedebt.yaml` | ReduceDebt | economy | "Use when the speaker, who is owed money by this person, agrees in this excha... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/repaydebt.yaml` | RepayDebt | economy | "Use when the speaker pays back, now, money they owe this person: coin toward... |
| `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/sellitem.yaml` | SellItem | economy | "Use when the speaker sells items from their own stock to a buyer who has pic... |

# Example Action Config

Excerpt from `Actions/Economy/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/addtodebt.yaml`:

```yaml
customCategory: economy
name: AddToDebt
description: "Use when the speaker adds a new charge to a tab this person already owes them (another round, another repair, a fee) in this exchange: another NPC must accept it, while {{ player.name }} is asked to confirm, so the speaker may charge their tab unasked. Not to open a first tab (CreateDebt). Not for an item handed over on credit: giving the item adds its value to the tab by itself, so charging it here bills it twice."
questEditorId: SeverActions
scriptName: SeverActions_Debt
executionFunctionName: AddToDebt_Execute
parameterMapping:
  - type: speaker
    name: akSpeaker
    description: the actor adding the charge — the merchant ringing up another round, the smith logging another repair
  - type: dynamic
    name: debtor
    description: "who owes the tab: exact name as listed in Nearby Actors, or the player's name"
  - type: dynamic
    name: amount
    description: "gold to add, a whole number above 0"
  - type: dynamic
    name: reason
    # optional is load-bearing: "leave empty" invites the LLM to omit the
    # key, and an omitted required key aborts execution at SkyrimNet's
    # missing-parameter check, so the tab is never charged.
    optional: true
```

# Related

- [Economy and Enterprise Scripts](/scripts/economy-enterprises.md) — Currency, debt and looting scripts implement economy actions.
- [Economy and Enterprises Prompts](/prompts/economy-enterprises.md) — Economy prompt layers set buy-and-sell dialogue rules.

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
