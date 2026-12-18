---
type: System
title: "Webview App Source"
description: "React and TypeScript source: modal host and registry, thread-setup modal, shared inputs, UI kit, zustand store, types and utilities."
resource: "ui-src/src/App.tsx"
tags: [react, typescript, modals]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

React and TypeScript webview application source: modal host and registry, the external thread-setup modal, shared inputs, UI kit primitives, the zustand modal store, types, and utilities. It documents 22 member source file(s): React Component (TSX) (14); TypeScript Module (7); Stylesheet (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `ui-src/src/App.tsx` | React Component (TSX) | 8.8KB | 225 |
| `ui-src/src/components/modals/ExternalThreadSetupModal.tsx` | React Component (TSX) | 11.6KB | 329 |
| `ui-src/src/components/modals/ModalHost.tsx` | React Component (TSX) | 26.1KB | 788 |
| `ui-src/src/components/modals/modalRegistry.ts` | TypeScript Module | 805B | 27 |
| `ui-src/src/components/shared/AppTooltip.tsx` | React Component (TSX) | 588B | 28 |
| `ui-src/src/components/shared/ErrorBoundary.tsx` | React Component (TSX) | 2.6KB | 71 |
| `ui-src/src/components/shared/SearchInput.tsx` | React Component (TSX) | 792B | 31 |
| `ui-src/src/components/shared/SelectInput.tsx` | React Component (TSX) | 2.5KB | 96 |
| `ui-src/src/components/ui/button.tsx` | React Component (TSX) | 2.6KB | 60 |
| `ui-src/src/components/ui/checkbox.tsx` | React Component (TSX) | 2.4KB | 77 |
| `ui-src/src/components/ui/input.tsx` | React Component (TSX) | 700B | 23 |
| `ui-src/src/components/ui/select.tsx` | React Component (TSX) | 5.7KB | 161 |
| `ui-src/src/components/ui/separator.tsx` | React Component (TSX) | 749B | 25 |
| `ui-src/src/components/ui/tooltip.tsx` | React Component (TSX) | 1003B | 31 |
| `ui-src/src/index.css` | Stylesheet | 1.4KB | 81 |
| `ui-src/src/lib/utils.ts` | TypeScript Module | 366B | 11 |
| `ui-src/src/main.tsx` | React Component (TSX) | 437B | 17 |
| `ui-src/src/store/uiBridge.ts` | TypeScript Module | 1.7KB | 57 |
| `ui-src/src/store/useModalStore.ts` | TypeScript Module | 7.5KB | 259 |
| `ui-src/src/types/modal.ts` | TypeScript Module | 2.0KB | 89 |
| `ui-src/src/utils/keys.ts` | TypeScript Module | 1.2KB | 45 |
| `ui-src/src/vite-env.d.ts` | TypeScript Module | 39B | 2 |

# Code Surface

### `ui-src/src/App.tsx`

- Exported symbols (1): `App`

### `ui-src/src/components/modals/ExternalThreadSetupModal.tsx`

- Exported symbols (1): `ExternalThreadSetupModal`

### `ui-src/src/components/modals/ModalHost.tsx`

- Exported symbols (7): `modalContainerVariants`, `toneIconContainerVariants`, `infoBoxVariants`, `itemBadgeVariants`, `renderToneIcon`, `ModalHostProps`, `ModalHost`

### `ui-src/src/components/modals/modalRegistry.ts`

- Exported symbols (3): `CustomModalTemplateProps`, `registerModalTemplate`, `getModalTemplate`

### `ui-src/src/components/shared/AppTooltip.tsx`

- Exported symbols (1): `AppTooltip`

### `ui-src/src/components/shared/ErrorBoundary.tsx`

- Exported symbols (1): `ErrorBoundary`

### `ui-src/src/components/shared/SearchInput.tsx`

- Exported symbols (1): `SearchInput`

### `ui-src/src/components/shared/SelectInput.tsx`

- Exported symbols (2): `SelectOption`, `SelectInput`

### `ui-src/src/components/ui/button.tsx`

- Exported symbols (1): `ButtonProps`

### `ui-src/src/components/ui/checkbox.tsx`

- Exported symbols (1): `CheckboxProps`

### `ui-src/src/lib/utils.ts`

- Exported symbols (2): `cn`, `isInGame`

### `ui-src/src/store/uiBridge.ts`

- Exported symbols (2): `sendOStimNetAction`, `initializeUIBridge`

### `ui-src/src/store/useModalStore.ts`

- Exported symbols (1): `useModalStore`

### `ui-src/src/types/modal.ts`

- Exported symbols (12): `ModalTone`, `ModalSize`, `ModalButtonVariant`, `ModalControlType`, `ModalSelectOption`, `ModalChecklistItem`, `ModalControl`, `ModalButton`, `ModalPayload`, `ModalChecklistItemState`, `ModalChecklistValue`, `ModalResponsePayload`

### `ui-src/src/utils/keys.ts`

- Exported symbols (3): `getNormalizedKeyCode`, `isEnterKey`, `isEscapeKey`

# Related

- [Webview Build Tooling](/ui/build-tooling.md) — build configuration producing the webview bundle

# Citations

All 22 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

