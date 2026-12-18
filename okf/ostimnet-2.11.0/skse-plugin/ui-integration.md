---
type: System
title: "Magelight UI Integration"
description: "UI manager, modal framework, retry, thread-setup and confirmation modals, Magelight API bridge and session epochs."
resource: "SKSE_Source/src/ui/MagelightUI_API.h"
tags: [ui, magelight, modals]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Native UI integration layer: the UI manager, modal manager, modal types, retry and thread-setup modals, session epochs, and the Magelight UI API bridge header. It documents 12 member source file(s): C++ Header (7); C++ Source (5).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/ui/MagelightUI_API.h` | C++ Header | 74.5KB | 1032 |
| `SKSE_Source/src/ui/ModalManager.cpp` | C++ Source | 16.2KB | 449 |
| `SKSE_Source/src/ui/ModalManager.h` | C++ Header | 3.0KB | 84 |
| `SKSE_Source/src/ui/ModalTypes.cpp` | C++ Source | 15.7KB | 397 |
| `SKSE_Source/src/ui/ModalTypes.h` | C++ Header | 6.4KB | 189 |
| `SKSE_Source/src/ui/RetryModal.cpp` | C++ Source | 3.1KB | 85 |
| `SKSE_Source/src/ui/RetryModal.h` | C++ Header | 529B | 18 |
| `SKSE_Source/src/ui/SessionEpoch.h` | C++ Header | 2.1KB | 73 |
| `SKSE_Source/src/ui/ThreadSetupModal.cpp` | C++ Source | 22.1KB | 529 |
| `SKSE_Source/src/ui/ThreadSetupModal.h` | C++ Header | 1.3KB | 39 |
| `SKSE_Source/src/ui/UIManager.cpp` | C++ Source | 35.9KB | 881 |
| `SKSE_Source/src/ui/UIManager.h` | C++ Header | 5.7KB | 131 |

# Code Surface

### `SKSE_Source/src/ui/MagelightUI_API.h`

- Types and enums (28): `ID3D11ShaderResourceView`, `MagelightApi1`, `MagelightApi2`, `MagelightApi3`, `Result`, `CallbackThread`, `Layer`, `Anchor`, `NetworkPolicy`, `Event`, `EventData`, `ModDesc`, `ViewDesc`, `VRPlacementDesc`, `VRHotkeyDesc`, `CursorDesc`
- Key declarations (14): `ViewId`, `bool`, `void`, `ImageId`, `Result`, `ModId`, `int32_t`, `PackVersion`, `RequestApiRaw`, `GetProcAddress`, `request`, `RequestApi2`, `RequestApi3`, `RequestApi4`
- Namespaces: `MAGELIGHT_API`

### `SKSE_Source/src/ui/ModalManager.cpp`

- Types and enums (0): -
- Key declarations (19): `ShowModal`, `move`, `ShowRawJsonModal`, `error`, `EnqueueEntry`, `lock`, `debug`, `ScheduleProcessQueue`, `HasActiveModal`, `ActiveModalHasTextInput`, `GetActiveModalId`, `GetQueuedModalCount`, `SendActiveModalToUI`, `ProcessQueueOnGameThread`, `HandleModalResponse`, `warn`, `CancelModalsForThread`, `info`, `Revert`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/ModalManager.h`

- Types and enums (2): `ModalManager`, `ModalEntry`
- Key declarations (13): `GetSingleton`, `ShowModal`, `ShowRawJsonModal`, `HandleModalResponse`, `HasActiveModal`, `ActiveModalHasTextInput`, `GetActiveModalId`, `GetQueuedModalCount`, `ProcessQueueOnGameThread`, `CancelModalsForThread`, `Revert`, `EnqueueEntry`, `ScheduleProcessQueue`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/ModalTypes.cpp`

- Types and enums (0): -
- Key declarations (11): `ModalToneToString`, `ModalSizeToString`, `ModalButtonVariantToString`, `ModalControlTypeToString`, `GetBool`, `GetString`, `GetInt`, `GetCheckedItemIds`, `GetUncheckedItemIds`, `IsItemChecked`, `GetItemSelectValue`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/ModalTypes.h`

- Types and enums (14): `ModalTone`, `ModalSize`, `ModalButtonVariant`, `ModalControlType`, `ModalSelectOption`, `ModalChecklistItem`, `ModalControl`, `ModalButton`, `ModalRequest`, `ModalResponse`, `enum ModalTone`, `enum ModalSize`, `enum ModalButtonVariant`, `enum ModalControlType`
- Key declarations (14): `ModalToneToString`, `ModalSizeToString`, `ModalButtonVariantToString`, `ModalControlTypeToString`, `ToJson`, `MakeCheckbox`, `MakeSelect`, `MakeTextInput`, `MakeChecklist`, `MakeInfoBox`, `Make`, `GetCheckedItemIds`, `GetUncheckedItemIds`, `GetItemSelectValue`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/RetryModal.cpp`

- Types and enums (1): `SharedCallbacks`
- Key declarations (5): `Show`, `void`, `warn`, `move`, `error`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/RetryModal.h`

- Types and enums (0): -
- Key declarations (2): `Show`, `void`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/SessionEpoch.h`

- Types and enums (1): `ScopedGameTask`
- Key declarations (10): `EpochCounter`, `GameTaskDepth`, `ScopedGameTask`, `IsInGameTaskScope`, `GetSessionEpoch`, `BumpSessionEpoch`, `IsSessionEpochCurrent`, `AddEpochTask`, `fn`, `AddCurrentEpochTask`
- Namespaces: `OStimNet`, `detail`

### `SKSE_Source/src/ui/ThreadSetupModal.cpp`

- Types and enums (0): -
- Key declarations (18): `ToLowerCopy`, `out`, `transform`, `CapitalizeCopy`, `FormatFormIdHex`, `RoleLabelForIntent`, `ResolveSelectedActorsFromIds`, `DeriveSecondaryActors`, `ExtractMainActorIds`, `ApplyThreadIntentAndRoles`, `info`, `MakeFunctionArguments`, `move`, `ShowExternalThreadSetup`, `warn`, `ShowHUDMessage`, `format`, `ShowThreadRolesModal`
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/ThreadSetupModal.h`

- Types and enums (2): `Actor`, `ThreadSetupModal`
- Key declarations (3): `GetSingleton`, `ApplyThreadIntentAndRoles`, `ShowThreadRolesModal`
- Namespaces: `RE`, `OStimNet`

### `SKSE_Source/src/ui/UIManager.cpp`

- Types and enums (0): -
- Key declarations (35): `Initialize`, `warn`, `error`, `info`, `StartListeningMenuEvents`, `Revert`, `lock`, `NotifyPlayerSceneTransition`, `thread`, `sleep_for`, `IsInSceneTransitionWindow`, `ShouldSuppressGameHotkeys`, `IsModalDisplayBlocked`, `RegisterJSListener`, `PostToGameThread`, `GameTaskTrampoline`, `void`, `OnUIReady`, `SyncViewVisibilityAndFocus`, `ReleaseFocusAndUIMode`, `RunAfterFocusReleased`, `ArmFocusMenuCloseFailsafe`, `DrainAfterFocusReleasedTasks`, `SendToUI` ... (+11 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/ui/UIManager.h`

- Types and enums (0): -
- Key declarations (32): `GetSingleton`, `CaptureMainThread`, `store`, `Initialize`, `StartListeningMenuEvents`, `IsInitialized`, `IsViewValid`, `IsDomReady`, `IsFocusOwned`, `IsOnMainThread`, `IsModalDisplayBlocked`, `GetView`, `RegisterJSListener`, `PostToGameThread`, `OnUIReady`, `SyncViewVisibilityAndFocus`, `RunAfterFocusReleased`, `SendToUI`, `Revert`, `IsInSceneTransitionWindow`, `ShouldSuppressGameHotkeys`, `ProcessEvent`, `OnMagelightEvent`, `OnUIModeExitCallback` ... (+8 more in source)
- Namespaces: `OStimNet`

# Related

- [Magelight Webview (Built)](/ui/magelight-webview.md) — built webview assets this native UI hosts

# Citations

All 12 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

