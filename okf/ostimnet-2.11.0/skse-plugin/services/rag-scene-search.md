---
type: Service
title: "RAG Scene Search"
description: "Embedding-backed scene candidate search with scene description utilities."
resource: "SKSE_Source/src/RagSceneSearchService.cpp"
tags: [rag, embeddings, scenes]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

RAG scene search service: embedding-backed scene candidate retrieval over the description datasets, with scene description utilities. It documents 3 member source file(s): C++ Header (2); C++ Source (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `SKSE_Source/src/RagSceneSearchService.cpp` | C++ Source | 74.0KB | 1664 |
| `SKSE_Source/src/RagSceneSearchService.h` | C++ Header | 7.8KB | 201 |
| `SKSE_Source/src/SceneDescriptionUtils.h` | C++ Header | 20.6KB | 454 |

# Code Surface

### `SKSE_Source/src/RagSceneSearchService.cpp`

- Types and enums (1): `AliasEntry`
- Key declarations (34): `IsWordBoundaryChar`, `CleanLlmQueryText`, `s`, `ReturnLatentString`, `IsActorSchlongified`, `ResolveActorSexLabel`, `DescribeAnatomyForPrompt`, `SanitizeCriteriaLine`, `ResolveNormalizedActorNames`, `isdigit`, `BuildActionDirectionHint`, `Reset`, `lock`, `IsLlmRagAvailable`, `warn`, `NormalizeQueryActorNames`, `transform`, `sort`, `unique`, `RunAsyncQueryAndEmbed`, `void`, `now`, `ExecuteNavigatorRagSearchOnGameThread`, `ResolveTopKAndRerankOnGameThread` ... (+10 more in source)
- Namespaces: `OStimNet`

### `SKSE_Source/src/RagSceneSearchService.h`

- Types and enums (6): `RagSearchRequestParams`, `RagSceneSearchService`, `SlotSnapshot`, `PostUndressPrefetch`, `RagCandidate`, `RagTopKResult`
- Key declarations (14): `GetSingleton`, `Reset`, `SearchSceneLatent`, `PrefetchPostUndressScene`, `ConsumePostUndressSceneLatent`, `ClearPrefetchedPostUndressScene`, `SearchAfterglowSceneAsync`, `void`, `NormalizeQueryActorNames`, `IsLlmRagAvailable`, `RunAsyncQueryAndEmbed`, `ExecuteNavigatorRagSearchOnGameThread`, `ExecuteNavigatorRagTopKOnGameThread`, `ResolveTopKAndRerankOnGameThread`
- Namespaces: `OStimNet`

### `SKSE_Source/src/SceneDescriptionUtils.h`

- Types and enums (1): `StructuralSceneDiff`
- Key declarations (26): `GetPositionDisplayNameMap`, `emplace`, `GetPositionAliasMap`, `GetCanonicalPositionSet`, `ResolvePosition`, `ExtractPositionFromSceneTags`, `ResolveActorNames`, `replace`, `BuildSceneDescription`, `info`, `reserve`, `GetSingleton`, `BuildCustomSceneDescription`, `ComputeScenePaceTier`, `GetSceneDescriptionWithoutPace`, `GetSceneDescription`, `PhaseRankToLabel`, `HumanizeActionType`, `transform`, `tolower`, `ExtractSceneActionLabels`, `size`, `push_back`, `BuildStructuralSceneDiff` ... (+2 more in source)
- Namespaces: `OStimNavigatorAPI`, `OStimNet`, `detail`

# Related

- [Animation Description Datasets](/data/animation-descriptions.md) — scene candidate datasets searched at runtime

# Citations

All 3 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

