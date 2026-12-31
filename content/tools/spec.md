---
title: Spec
seo_title: "Kujo Spec: Structured Task Contracts"
description: Turn a request into a structured, checkable task contract.
template: docs
section: Tools
nav_title: Spec
order: 30
audience: developer
difficulty: beginner
status: local scope verified
version: "1.0.3"
last_updated: "2026-12-31"
scope: local-first
source_repo: spec
previous: /tools/kennel/
next: /tools/eval/
tags: [tool, contracts, tasks]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [spec v1.0.3](https://github.com/kujolang/spec/releases/tag/v1.0.3).


## Use it when…

The request is too open-ended to evaluate safely and needs an objective, constraints, acceptance checks, and completion state.

## Interface overview

| Surface | What is available |
| --- | --- |
| Contracts | `.spec.yml`, `.spec.yaml`, `.spec.toml`, and `.spec.json` |
| Authoring | `spec init`, `template`, `list`, `search`, and `status` |
| Validation | `spec validate`, `validate-all`, and `ci` |
| Handoffs | `render`, `export`, `export-agent-context`, `export-eval`, and `graph` |

## Main workflows

- Start from a blank contract, a local template, JSON, or an approved GitHub issue source.
- Validate objectives, scope, constraints, acceptance checks, and completion criteria before execution.
- Export a human-readable brief, agent context, Eval input, or a structured automation envelope.
- Run the CI command to make invalid or stale task contracts fail deterministically.

## Five-minute example

```bash
spec validate task.spec.yml
spec render task.spec.yml
spec export-agent-context task.spec.yml
```

## What you get

A structured task contract that can be handed to an agent or workflow and checked after the run.

## How it fits

Use [Scout](/tools/scout/) and [Scent](/tools/scent/) to focus the context before execution.

## Boundaries

Spec defines work; it does not itself run untrusted code or prove that an implementation is correct.

## Reference

See the [Spec repository](https://github.com/kujolang/spec).
