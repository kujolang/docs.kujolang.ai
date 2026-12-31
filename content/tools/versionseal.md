---
title: VersionSeal
seo_title: "VersionSeal: Approvals Bound to Artifact Checksums"
description: Bind human approval and authority to an exact checksum-verified version.
template: docs
section: Tools
nav_title: VersionSeal
order: 315
audience: all
difficulty: advanced
status: production-oriented local scope
version: "0.3.1"
last_updated: "2026-12-31"
scope: local-first approval evidence
source_repo: versionseal
tags: [tool, approval, checksums, governance]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [versionseal v0.3.1](https://github.com/kujolang/versionseal/releases/tag/v0.3.1).

## Use it when…

An approval must identify an exact artifact version, actor authority, policy, expiry, quorum, separation of duties, and revocation state.

## Five-minute example

```bash
versionseal init --state .versionseal --json
versionseal approve --input fixtures/core.json --actor approver --json
versionseal validate --json
versionseal export --output versionseal-export.json --json
```

## What you get

Immutable approval and revocation records, checksum verification, audit events, policy evaluation, optional RSA/HMAC evidence, and portable exports.

## Boundaries

VersionSeal does not provide hosted identity. Authority, key custody, and organization-specific approval policy must be established by the deployment.

## Reference

See the [VersionSeal repository](https://github.com/kujolang/versionseal).
