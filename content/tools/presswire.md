---
title: PressWire
seo_title: "PressWire: Approval-Gated Publishing"
description: Execute approval-gated publication effects with idempotency and receipts.
template: docs
section: Tools
nav_title: PressWire
order: 320
audience: all
difficulty: advanced
status: production-oriented local scope
version: "0.3.0"
last_updated: "2026-12-31"
scope: local-first publication gateway
source_repo: presswire
tags: [tool, publishing, approvals, receipts]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [presswire v0.3.0](https://github.com/kujolang/presswire/releases/tag/v0.3.0).

## Use it when…

A publication effect needs preflight checks, approval evidence, idempotency, resumable reconciliation, explicit compensation, corrections, and a durable receipt.

## Five-minute example

```bash
presswire init --state .presswire --json
presswire preflight --input fixtures/core.json --actor publisher --json
presswire validate --json
presswire export --output presswire-export.json --json
```

## What you get

Immutable publication records, append-only audit events, bounded effect state, receipts, correction evidence, and optional VersionSeal verification.

## Boundaries

CMS, Git-static, newsletter, and other delivery providers are optional adapters. PressWire does not claim hosted identity or distributed multi-host coordination.

## Reference

See the [PressWire repository](https://github.com/kujolang/presswire).
