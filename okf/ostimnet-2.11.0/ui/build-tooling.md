---
type: Config
title: "Webview Build Tooling"
description: "Vite, Tailwind, PostCSS and TypeScript configuration, package manifests and entry HTML."
resource: "ui-src/index.html"
tags: [vite, tailwind, build]
timestamp: 2026-12-18T05:13:02Z
---

# Overview

Webview build tooling: Vite, Tailwind, PostCSS and TypeScript configuration, the npm manifests, and the source entry HTML. It documents 7 member source file(s): JavaScript (2); HTML (1); NPM Lockfile (1); NPM Manifest (1); TypeScript Config (1); TypeScript Module (1).

# Member Files

| Path | Kind | Size | Lines |
|------|------|------|-------|
| `ui-src/index.html` | HTML | 362B | 14 |
| `ui-src/package-lock.json` | NPM Lockfile | 121.6KB | 3545 |
| `ui-src/package.json` | NPM Manifest | 921B | 36 |
| `ui-src/postcss.config.js` | JavaScript | 86B | 7 |
| `ui-src/tailwind.config.js` | JavaScript | 2.3KB | 78 |
| `ui-src/tsconfig.json` | TypeScript Config | 601B | 25 |
| `ui-src/vite.config.ts` | TypeScript Module | 1.1KB | 45 |

# Code Surface

### `ui-src/package.json`

- name: `ostimnet-ui`
- scripts (3): build, dev, preview
- dependencies listed (20): @radix-ui/react-select, @radix-ui/react-separator, @radix-ui/react-slot, @radix-ui/react-tooltip, @types/node, @types/react, @types/react-dom, @vitejs/plugin-react, autoprefixer, class-variance-authority, clsx, lucide-react, postcss, react, react-dom, tailwind-merge, tailwindcss, typescript, vite, zustand

### `ui-src/postcss.config.js`

- keys: plugins, tailwindcss, autoprefixer

### `ui-src/tailwind.config.js`

- keys: content, theme, extend, colors, window, panel, DEFAULT, raised, inset, accent, bright, deep

### `ui-src/tsconfig.json`

- top-level keys: compilerOptions, include

# Notes

- package-lock.json pins the dependency tree resolved from package.json; the lockfile is intentionally summarized only by name here.

# Citations

All 7 member files listed above resolve under the bundle source tree `sources/OStimNet-2.11.0` (paths shown relative to that root; the `resource` frontmatter points at the primary member file).

