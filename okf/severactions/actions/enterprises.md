---
type: Action set
title: "Enterprises Actions"
description: "Enterprises actions: hire stewards and retainers, taxes, loans, arrears and employment."
resource: "Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brushoffretainer.yaml"
tags: [enterprises, retainers, taxes, loans]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Enterprises actions: hire stewards and retainers, taxes, loans, arrears and employment. This concept documents 20 member source file(s): SkyrimNet Action Configs (20).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brushoffretainer.yaml` | BrushOffRetainer | employment | "Use when {{ player.name }}, face to face, waves away, mocks or threatens the... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/collectauthorizedtaxes.yaml` | CollectAuthorizedTaxes | sa_taxes | No eventString: CollectAuthorizedTaxes records final_audit_paid or final_audit_short it... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/collectfromretainer.yaml` | CollectFromRetainer | employment | "Use when {{ player.name }} asks the speaker, their retainer, to hand over wh... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/collectfromsteward.yaml` | CollectFromSteward | employment | "Use when {{ player.name }} asks the speaker, their hold steward, for the hol... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dismissretainer.yaml` | DismissRetainer | employment | "Use when {{ player.name }} ends the speaker's work for them, in this exchang... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/dismisssteward.yaml` | DismissSteward | employment | "Use when {{ player.name }} relieves the speaker of their hold stewardship, i... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/employment.yaml` | Employment | employment | "Category: the speaker working for the player as a retainer or hold steward:... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/forgiveloan.yaml` | ForgiveLoan | employment | "Use when {{ player.name }} writes off the loan the speaker still owes, in th... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/grantloan.yaml` | GrantLoan | employment | "Use when {{ player.name }} agrees, in this exchange, to lend the speaker the... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/grantretainerraise.yaml` | GrantRetainerRaise | employment | "Use when {{ player.name }} clearly commits, in this exchange, to better pay... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/granttaxrelief.yaml` | GrantTaxRelief | sa_taxes | "Use when the speaker, as jarl, decides in this line to ease the hold's tax o... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/hireretainer.yaml` | HireRetainer | employment | "Use when the speaker has just agreed, in this conversation, to work for {{ p... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/hiresteward.yaml` | HireSteward | employment | "Use when {{ player.name }} appoints the speaker, one of their retainers, ste... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/negotiateterms.yaml` | NegotiateTerms | employment | "Use when {{ player.name }} answers the speaker's request for better terms wi... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/payarrears.yaml` | PayArrears | employment | "Use when {{ player.name }} pays the speaker, their retainer, the back-wages... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/pressthedemand.yaml` | PressTheDemand | sa_taxes | "Use when {{ player.name }} refuses the Final Audit outright, mocks or denies... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/raiseholdtaxes.yaml` | RaiseHoldTaxes | sa_taxes | "Use when the speaker, as jarl, decides in this line to raise the hold's tax... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/reassureretainer.yaml` | ReassureRetainer | employment | "Use when {{ player.name }}, face to face, sincerely takes up the speaker's g... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/refuseloan.yaml` | RefuseLoan | employment | "Use when {{ player.name }} clearly says no to the speaker's request for a lo... |
| `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/taxes.yaml` | Taxes | sa_taxes | "Category: the tax on the player's businesses: a jarl eases or raises the hol... |

# Example Action Config

Excerpt from `Actions/Enterprises/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/brushoffretainer.yaml`:

```yaml
customCategory: employment
name: BrushOffRetainer
description: "Use when {{ player.name }}, face to face, waves away, mocks or threatens the speaker's grievance about their work, or answers it with hollow words and a change of subject. The grievance hardens: morale drops, a free retainer may give notice on the spot, a tribute payer turns openly defiant. Not for small talk that never touches the grievance. Use this or ReassureRetainer at most once per conversation."
questEditorId: SeverActions
scriptName: SeverActions_Enterprises
executionFunctionName: BrushOffRetainer
parameterMapping:
  - type: speaker
    name: akActor
    description: the retainer whose grievance was dismissed
enabled: true
defaultPriority: 5
eligibilityRules:
  - conditions:
      - decoratorName: "is_in_combat"
        arguments: ["currentActor"]
        comparisonOperator: "=="
        expectedValue: false
    logicalOperator: "AND"
    required: true
  - conditions:
      # retainer_grievance is non-empty when they hold a grievance OR a
```

# Related

- [Economy and Enterprises Prompts](/prompts/economy-enterprises.md) — The enterprises prompt family is the largest context module.
- [Native API Documents](/platform/api-reference.md) — The Employment API document backs retainer and steward actions.
- [Player Guide](/docs/player-guide.md) — The enterprises and outlaws guide explains retainer employment.
- [Levy Soldier Models](/content/levy-models.md) — Levy armor models dress imperial employers and soldiers.

# Citations

All 20 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
