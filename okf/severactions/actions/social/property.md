---
type: Action set
title: "Property Actions"
description: "Ownership transfer action for claiming property."
resource: "Actions/Property/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/transferownership.yaml"
tags: [property, ownership]
timestamp: 2026-11-24T18:10:32Z
---

# Overview

Ownership transfer action for claiming property. This concept documents 1 member source file(s): SkyrimNet Action Configs (1).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `Actions/Property/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/transferownership.yaml` | TransferOwnership | items | default() guards the render: an omitted optional is not an eventString variable. |

# Example Action Config

Excerpt from `Actions/Property/SKSE/Plugins/SkyrimNet/external/severause.severactions/actions/transferownership.yaml`:

```yaml
customCategory: items
name: TransferOwnership
description: "Use only when the speaker formally hands {{ player.name }} a house or building they own in this line, deed and keys from now on: a Jarl rewarding a great service, an owner giving up their home or business. Only its owner, a member of the household or guild that owns it, or that hold's Jarl can grant it; a steward or courtier cannot, even on the Jarl's word. Anyone living there keeps their place. Not for inviting {{ player.name }} to stay, renting a room, a sale still being haggled over, or a promise for later."
questEditorId: SeverActions
scriptName: SeverActions_Property
executionFunctionName: TransferOwnership
parameterMapping:
  - type: speaker
    name: akActor
    description: the actor with authority to grant the property — its current owner, a member of its owning faction, or the Jarl whose hold contains it
  - type: dynamic
    name: propertyName
    # optional: an omitted required key aborts the call.
    optional: true
    default: ""
    description: "the building being granted, by name (e.g. 'Bannered Mare', 'Breezehome'); leave empty for the building the speaker and the player are both standing in"
# default() guards the render: an omitted optional is not an eventString variable.
eventString: "{{ actor.name }} has transferred ownership of {{ default(propertyName, \"their property\") }} to {{ player.name }}"
enabled: true
useConfirmationWindow: true
defaultPriority: 5
eligibilityRules:
```

# Citations

All 1 member files listed above resolve under the bundle source tree `sources/SeverActions-4.9.2` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
