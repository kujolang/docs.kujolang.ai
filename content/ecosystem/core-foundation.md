---
title: Core / Foundation
seo_title: "Kujo Core Language and Runtime"
description: The Kujo runtime, package, execution, and collaboration foundation.
template: docs
section: Ecosystem
nav_title: Core / Foundation
order: 10
audience: all
difficulty: beginner
status: local scope verified
version: current
last_updated: 2026-11-20
tags: [ecosystem, foundation]
---

The foundation contains four primary repositories:

- [Kujo](/tools/kujo/) — the language, VM-first runtime, CLI, standard library, and local project workflow.
- [Kennel](/tools/kennel/) — deterministic manifests, dependencies, lockfiles, source policy, and trust policy.
- [Workcell](/tools/workcell/) — bounded Docker or Podman execution with declared artifacts and integrity receipts.
- [Source](/tools/source/) — an agent-first collaboration platform built around Git, work, evidence, and bounded capabilities.

Kujo `v1.10.0` is published with platform binaries, checksums, a deterministic source archive and matching npm packages. Its Agent Development Platform composes explicit Kennel, Agents SDK, AI SDK, MCP, RAG, Dispatch, Eval, Workcell, Watchdog, RunLedger, and Relay boundaries without folding those tools into opaque hosted state. Kennel and Workcell keep local and deployment boundaries explicit. [Source 0.1.0](/tools/source/) is a public MIT release installed with Git and npm. It remains experimental; exposed storage and worker paths require deployment-specific validation.

See the [dated ecosystem release inventory](/ecosystem/releases/) for current package versions and source-only changes.
