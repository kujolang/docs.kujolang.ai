---
title: Kujo
seo_title: "Kujo Language, Runtime and CLI"
description: Write and run local-first Kujo programs.
template: docs
section: Tools
nav_title: Kujo
order: 10
audience: developer
difficulty: beginner
status: stable v1.12.0
version: 1.12.0
last_updated: 2026-12-31
scope: local-first
source_repo: kujo
next: /tools/kennel/
tags: [tool, foundation, language]
---


## Kujo 1.12.0 runtime release

[Kujo 1.12.0](https://github.com/kujolang/kujo/releases/tag/v1.12.0) adds array and dictionary comprehensions, offline builtin lookup with `kujo api`, and optional diagnostics with `kujo check --strict`. It preserves write order for asynchronous writes to the same path and improves database pool cleanup. The VM remains the default. Tests now check exit status as well as output. For an intentional failure, add a sibling `.exit` file with the expected code. See the [release notes](https://github.com/kujolang/kujo/blob/main/docs/RELEASE_NOTES_1_12_0.md).

## Use it when…

You want to write a small program, check it, and run it with the same VM-first CLI path used by the rest of the ecosystem.

## Interface overview

| Surface | What is available |
| --- | --- |
| Run and inspect | `kujo run <file>`, `kujo check <file>`, `kujo doctor` |
| Test and document | `kujo test`, `kujo test-run <file>`, `kujo docgen <path>` |
| Projects and packages | `kujo init`, `kujo package-add`, `kujo package-install --frozen` |
| Agent Projects | `kujo agent new`, `kujo agent inspect`, `kujo agent run`, `kujo agent eval` |
| Runtime modes | VM by default; tree-walking interpreter fallback with `--interpreter` |

## Main workflows

- Run ordinary programs on the VM path and use `check` for validation without execution.
- Use `--untrusted` with explicit capability flags when a script should not inherit trusted access.
- Create reproducible package state with a manifest and `kujo.lock`, then verify it with frozen installs.
- Use `doctor` and JSON output when automation needs structured environment diagnostics.

## Five-minute example

```bash
kujo check hello.kujo
kujo run hello.kujo
kujo doctor --json
```

## What you get

A `kujo.toml` project, a source entry point, and explicit CLI output you can inspect or capture.

## How it fits

Start here, then add [Kennel](/tools/kennel/) when the project needs dependencies.

## Boundaries

Kujo `v1.12.0` is the current published stable release. The CLI coordinates repository-owned Agent Projects, but their provider, runtime, retrieval, evaluation, observability, and package capabilities remain explicit ecosystem dependencies rather than hidden core services.

## What changed in 1.8

Kujo 1.8.0 makes optional analysis more useful without making the language less dynamic. Nested destructuring, known module exports, struct fields, async completion values and callable aliases now feed one immutable analysis model shared by CLI checking and the LSP. Diagnostics, hover and completion reuse that model, including safe invalidation for edited imports.

Structs can declare generator methods with `func*` in both engines. Generator resume no longer clones the continuation's already-owned bytecode chunk; the retained change improved the paired nested-generator alias median by 6.7%. Control-flow optimizer changes that did not clear measurement and safety thresholds were not retained.

Durable review, checkpoints, restart/resume and external-effect replay control are implemented with companion tools such as Dispatch. Watchdog and RunLedger observe and correlate evidence; they do not become workflow authority.

### Companion contracts

Wave C effect assurance remains **beta, opt-in, required/deny within a bounded single-effect domain**, with alpha compatibility retained. SQLite, Workcell Git CAS and Ability application profiles supply effect-specific predicates; Dispatch owns replay admission.

Wave D generic interoperability and participant SDK APIs remain **alpha** under a **trusted-local-host model**. Six participant forms, including independent TypeScript and Python implementations, have been exercised. Participant SDK packages remain **private/unpublished**. A correlation match is not permission to replay.

This release does not promise exactly-once execution, universal rollback, general machine-loss recovery, remote authenticated participant trust, multi-effect assurance or stable participant SDK APIs. Source-blind agent adopter rehearsal passed; human adopter usability remains post-release validation.

See the [1.8.0 release and checksums](https://github.com/kujolang/kujo/releases/tag/v1.8.0), [release-readiness evidence](https://github.com/kujolang/kujo/blob/v1.8.0/docs/KUJO_1_8_RELEASE_READINESS.md), and [publication record](https://github.com/kujolang/kujo/blob/main/release/kujo-1.8.0-publication.json).

## Runtime maintenance

Use [`kujo upgrade`](/upgrade/) to update a supported standalone runtime from official stable binaries. `kujo upgrade --check --json` reports availability without changing files. Exact-version selection, downgrade policy, managed-install guidance, and recovery are documented in the guide. The command updates only the runtime; package-manager installations use their original manager.

## Native scripting

Kujo v1.8.0 supports isolated imports and native package-installer primitives, alongside bounded web-data processing and confined file publication. Read [How the runtime works](/learn/runtime/) for usage and Linux/macOS boundaries. Kennel remains a separate installation and release.

## Reference

Use `kujo --help`, `kujo agent --help`, `kujo doctor --json`, the [language basics](/learn/language-basics/) guide, the [Agent Projects guide](/build/owned-agent-projects/), and the [Kujo repository](https://github.com/kujolang/kujo).

## Runtime patch 1.8.1

[Kujo 1.8.1](https://github.com/kujolang/kujo/releases/tag/v1.8.1) is published and is the required runtime for Dispatch 1.4.0 and the Paperclip expansion. See the release for patch details; the 1.8.0 feature overview above remains historical.

## Kujo 1.8.2 maintenance release

[Kujo 1.8.2](https://github.com/kujolang/kujo/releases/tag/v1.8.2) resolves ZIP security advisories and retired YAML, credential-store and bincode dependencies. It preserves Kujo archive behavior, stored credentials and legacy hyphenation dictionaries, corrects native dictionary handling and tightens capability and filesystem boundaries. Bounded HTTP stream collection is available. Rust embedders accessing `Value::ZipArchive.writer` must follow the [ZIP 9 migration guide](https://github.com/kujolang/kujo/blob/v1.8.2/docs/ZIP_9_RUST_MIGRATION.md); Kujo scripts require no archive API migration.

See the [release notes](https://github.com/kujolang/kujo/blob/main/docs/RELEASE_NOTES_1_8_2.md). Rust 1.89 remains the source-build minimum; companion protocols and participant SDKs are not promoted by this patch.


## Kujo 1.11.0 runtime release

[Kujo 1.11.0](https://github.com/kujolang/kujo/releases/tag/v1.11.0) adds `kujo find` and `std.find` for file discovery, `kujo grep` and `std.search` for text search, and bounded queueing for database pools. The VM remains the default. See the [release notes](https://github.com/kujolang/kujo/blob/main/docs/RELEASE_NOTES_1_11_0.md).

## Kujo 1.10.0 runtime release

[Kujo 1.10.0](https://github.com/kujolang/kujo/releases/tag/v1.10.0)
includes runtime correctness fixes, bounded loop and collection optimizations,
date and timezone dependency maintenance, and separate Linux/macOS and Windows
JIT memory disclosures. See the
[release notes](https://github.com/kujolang/kujo/blob/main/docs/RELEASE_NOTES_1_10_0.md)
and [publication record](https://github.com/kujolang/kujo/blob/main/release/kujo-1.10.0-publication.json)
for compatibility and verification details.

## Kujo 1.9.0 runtime release

[Kujo 1.9.0](https://github.com/kujolang/kujo/releases/tag/v1.9.0) adds checked nested collection and struct writes, strict UTF-8 conversion, byte iteration, fallible comparator sorting, regex callbacks and match counting, headerless CSV, decimal formatting and wrapping arithmetic. Shared bytecode and copy-on-write storage improvements preserve retained values and atomic failed writes.

Native installation and upgrades from 1.8.2 and npm installation passed on all five targets. The [publication record](https://github.com/kujolang/kujo/blob/main/release/kujo-1.9.0-publication.json) identifies the exact source and verification runs. Companion protocols and participant SDKs retain their alpha and beta limits.
