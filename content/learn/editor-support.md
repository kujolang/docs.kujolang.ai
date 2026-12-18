---
title: Editor and CLI support
seo_title: "Editor and CLI Support for Kujo"
description: Use the CLI, LSP, and editor adapters to keep feedback close to the file you are editing.
custom_url: editor-support
template: docs
section: Learn Kujo
nav_title: Editor and CLI support
order: 50
audience: developer
difficulty: beginner
status: stable
version: current
last_updated: 2026-12-17
previous: /learn/packages/
next: /learn/ai-runtime/
tags: [editor, lsp, cli]
---


The CLI is the compatibility baseline. LSP and editor adapters add completion, definition, references, hover, diagnostics, rename, and code actions where the adapter is available.

## VS Code

Install [Kujo Language Tools](https://marketplace.visualstudio.com/items?itemName=kujolang.kujo-language-tools) from the Visual Studio Marketplace or run this command in a terminal.

```bash
code --install-extension kujolang.kujo-language-tools
```

Open a file named `hello.kujo` and check that the language mode is **Kujo**. Version 0.1.2 includes syntax highlighting and a K icon in Explorer and tabs. If the K is missing, check **Preferences: File Icon Theme**. Some themes override language icons.

For completion and diagnostics, [install Kujo](/install/) and check that `kujo lsp --help` works in a terminal. If VS Code cannot find Kujo, set `kujo.lsp.command` to the absolute executable path and the `lsp` argument. For highlighting alone, set `kujo.lsp.enabled` to `false`.

## Cursor, Windsurf and VSCodium

[Download Kujo Language Tools 0.1.2](/assets/downloads/kujo-language-tools-0.1.2.vsix). In the command palette, run **Extensions: Install from VSIX...** and select the downloaded file. Install the Kujo CLI for language server features. Open a `.kujo` file and hover over a function call to check its signature.

We tested file recognition and hover in Cursor 3.32.10, Devin Desktop 3.14.30833 (formerly Windsurf) and VSCodium 1.143.17232 on macOS. The K icon depends on your file icon theme.

The VSIX SHA-256 is `f623167ee8e3a18ed992081f2c0f4265411d03bbca7753595617df3d90f8d7fd`.

## Zed

[Kujo for Zed](https://github.com/kujolang/kujo-zed) is available as a development extension. It uses Tree-sitter for highlighting and outlines, and the local Kujo CLI for hover and completion.

1. Install Kujo, then install Rust with rustup.
2. Run `rustup target add wasm32-wasip2` and then `git clone https://github.com/kujolang/kujo-zed.git`.
3. In Zed's command palette, run **zed: install dev extension** and select the cloned folder. The first build needs an internet connection.
4. Open a `.kujo` file and check that the language selector says **Kujo**.

## CLI and language server

Kujo 1.8 shares one immutable analyzed-program model between `kujo check` and
the LSP. Hover and completion can expose inferred variables, callable
signatures, struct fields, methods and imported namespace members. Optional
checker findings remain warnings: genuinely dynamic values still use gradual
fallback instead of becoming runtime type gates.

Open files are analyzed once per content revision and reused across diagnostics,
hover and completion. Editing an imported module refreshes open direct and
transitive dependents, including unsaved buffers; closing the buffer returns
analysis to disk state. Stale results after an edit are a bug, not an accepted
cache tradeoff.

Keep the command loop close to the file:

```bash
kujo check src/main.kujo
kujo format src/main.kujo
kujo lint src/main.kujo
```

When an editor integration behaves differently from the CLI, reproduce the issue with the CLI first and capture the exact version and command.
