---
type: Record-set
title: "ESP Spells and Magic Effects"
description: "Spriggit records for the seven decline spells and their seven magic effects."
resource: ".spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineChangeSexActivityEffect - 00000B_TT_OStimNet.esp.yaml"
tags: [esp, spells, effects]
timestamp: 2026-12-18T05:13:43Z
---

# Overview

Spriggit records for the seven decline spells and their seven magic effects. This concept documents 14 member source file(s): SkyrimNet Action Configs (14).

# Member Files

## SkyrimNet Action Configs

| File | Action name | Category | Notes |
|---|---|---|---|
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineChangeSexActivityEffect - 00000B_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineChangeSexPaceEffect - 00000E_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineInviteToYourSexEffect - 00000C_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineJoinOngoingSexEffect - 00000D_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineStartAffectionSceneEffect - 000004_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineStartNewSexEffect - 00000A_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineStopSexEffect - 00000F_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineChangeSexActivitySpell - 000011_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineChangeSexPaceSpell - 000014_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineInviteToYourSexSpell - 000012_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineJoinOngoingSexSpell - 000013_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineStartAffectionSceneSpell - 000009_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineStartNewSexSpell - 000010_TT_OStimNet.esp.yaml` | - | - | - |
| `.spriggit/TT_OStimNet.esp/Spells/TTON_DeclineStopSexSpell - 000015_TT_OStimNet.esp.yaml` | - | - | - |

# Example Action Config

Excerpt from `.spriggit/TT_OStimNet.esp/MagicEffects/TTON_DeclineChangeSexActivityEffect - 00000B_TT_OStimNet.esp.yaml`:

```yaml
FormKey: 00000B:TT_OStimNet.esp
EditorID: TTON_DeclineChangeSexActivityEffect
VirtualMachineAdapter:
  Scripts:
  - Name: TTON_DeclineEffect
    Properties:
    - MutagenObjectType: ScriptObjectProperty
      Name: currentSpell
      Object: 000011:TT_OStimNet.esp
Name:
  TargetLanguage: English
  Value: TTON_DeclineChangeSexActivityEffect
Flags:
- NoHitEvent
- NoDuration
- NoMagnitude
- NoArea
- HideInUI
- NoHitEffect
Archetype:
  MutagenObjectType: MagicEffectArchetype
  Type: Script
```

# Citations

All 14 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).
