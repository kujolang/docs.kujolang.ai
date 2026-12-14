---
title: Eval
seo_title: "Kujo Eval: Deterministic Acceptance Checks"
description: Run deterministic acceptance checks locally or in CI.
template: docs
section: Tools
nav_title: Eval
order: 40
audience: developer
difficulty: intermediate
status: released
version: 2.0.0
last_updated: "2026-12-14"
scope: local-first
source_repo: eval
previous: /tools/spec/
next: /tools/scout/
tags: [tool, evaluation, checks]
---


## Use it when…

You need explicit, deterministic checks around JSON, HTTP, files, commands, or a policy decision.

## Interface overview

| Surface | What is available |
| --- | --- |
| Suites | JSON suite files with JSON, HTTP, file, command, and policy checks |
| Execution | `run`, parallel workers, summary-only output, and output directories |
| Review | `report`, `compare`, snapshots, and HTML/JSON output |
| Integrity | `lint`, `list-checks`, `policy-explain`, and `verify-manifest` |

## Install

Use Kujo **1.10.0 or newer**. In a Kennel project, use `kennel add eval@2.0.0`. To run the example below, clone the [tagged Eval source](https://github.com/kujolang/eval/releases/tag/v2.0.0) and work from its root.

## Main workflows

- Define acceptance checks in a versioned suite and run them locally with deterministic fixtures.
- Write artifacts and checksums to a dedicated output directory for CI or review.
- Render a saved run as HTML, or compare it with a frozen baseline. Inspect comparison eligibility before assigning a regression.
- Verify the artifact manifest before treating a copied evidence directory as trustworthy.

## Five-minute example

```bash
kujo run main.kujo run examples/release_gate_suite.json --output-dir .eval-run --artifact-checksums --json
kujo run main.kujo report examples/release_gate_suite.json --output-dir .eval-run --format html
kujo run main.kujo verify-manifest --output-dir .eval-run --json
kujo run main.kujo verify-receipt .eval-run/eval-receipt.json
```

## CI verdicts

`run` exits `0` when the gate passes, `1` on a failed assertion, and `2` when evaluation is incomplete, inconclusive, or invalid. Read the recorded gate verdict and coverage before using a run as release evidence. Strict mode also requires bound identity and evidence.

## What you get

Check results, policy explanations, snapshots, and a report suitable for local review or CI.

## How it fits

Run Eval after [Dispatch](/tools/dispatch/) or repository tests have produced a result.

## Boundaries

Eval is an acceptance-check runner, not a general sandbox.

## Reference

See the [Eval 2.0.0 release](https://github.com/kujolang/eval/releases/tag/v2.0.0), the [migration guide](https://github.com/kujolang/eval/blob/v2.0.0/docs/MIGRATION.md), and the [Kennel package](https://kennel.kujolang.ai/eval/2.0.0/).
