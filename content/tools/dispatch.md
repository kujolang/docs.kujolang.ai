---
title: Dispatch
seo_title: "Dispatch: Resumable Workflow Orchestration"
description: Orchestrate resumable, approved, and auditable workflows.
template: docs
section: Tools
nav_title: Dispatch
order: 60
audience: developer
difficulty: intermediate
status: local scope verified
version: "1.4.2"
last_updated: "2026-12-31"
scope: local-first
source_repo: dispatch
previous: /tools/scout/
next: /tools/mcp/
tags: [tool, workflows, orchestration]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [dispatch v1.4.2](https://github.com/kujolang/dispatch/releases/tag/v1.4.2).


## Use it when…

A task is a sequence of steps that can pause, resume, require approval, and leave a run receipt.

## Interface overview

| Surface | What is available |
| --- | --- |
| Execute | `demo`, workflow templates, workflow files, JSON inputs, and tool allow/deny lists |
| Continue | `resume` and decision-file resume paths |
| Inspect | `runs`, `show`, `inspect`, JSON output, filtering, and diagnostics |
| Operate | `doctor`, guarded `cleanup`, `export-run`, and `import-run` |
| Route | Deterministic agent/provider/model selection with policy constraints, evaluation, and bounded fallback |

## Main workflows

- Run a named or file-based workflow with explicit inputs, policy profile, and tool boundaries.
- Pause at approval or cancellation points and resume from persisted run state.
- Inspect lifecycle events and trace payloads without rerunning the workflow.
- Export a signed run bundle for handoff, then verify it when importing elsewhere.
- Validate and explain a routed workflow before execution; persisted route decisions and fallback evidence remain inspectable on resume.

## Five-minute example

```bash
kujo run dispatch.kujo demo "Research topic" --yes --non-interactive
kujo run dispatch.kujo runs
```

## What you get

Resumable workflow state, step events, approval boundaries, route decisions, and an inspectable run record.

## How it fits

Start with [Spec](/tools/spec/) and capture the result with [RunLedger](/tools/runledger/).

## Boundaries

Live integrations need separate proof; local workflow orchestration is the documented scope.

## Reference

See the [Dispatch repository](https://github.com/kujolang/dispatch).

## Dispatch 1.4.1

[Dispatch 1.4.1](https://github.com/kujolang/dispatch/releases/tag/v1.4.1)
requires Kujo 1.8.1 and uses released AI SDK and Agents SDK dependencies. It retains
process-owned run locks, durable review checkpoints, failure-control decisions,
restart-safe continuation, retrieval preferences and bounded evidence inspection.
Stop older workers before upgrading and retain a backup; do not mix locking or
protected-state formats across versions. Follow the repository's
[upgrade guidance](https://github.com/kujolang/dispatch/blob/v1.4.1/docs/UPGRADING_TO_1_3.md).

`resume-decision` preserves configured tool authorization. An approval applies to
its reviewed step, not every later gate; concurrent delivery cannot create another
permission. Dispatch remains the sole replay/admission authority.

### Companion contracts

Wave C beta assurance remains opt-in in the bounded single-effect required/deny
domain; alpha compatibility remains. SQLite, Workcell Git CAS and Ability supply
live effect verification. Wave D alpha handoffs correlate participant and result
references without granting replay permission. Participant SDKs remain alpha and
unpublished under the trusted-local-host model. Effect-set diagnostics are
read-only. A separate opt-in operator API admits one explicitly selected,
verified not-started SQLite effect. It does not replay the parent action or
automatically execute the remaining effects.

No exactly-once effect guarantee, universal rollback, general machine-loss
recovery, remote participant authentication or stable participant SDK is claimed.
Source-blind agent adoption is technical evidence; human usability validation
remains separate. See the
[release notes](https://github.com/kujolang/dispatch/releases/tag/v1.4.1).

## Agent City

[Agent City](/showcases/agent-city/) shows supported Dispatch task and workflow state alongside the underlying evidence.

## Upgrade to 1.4.0

Dispatch 1.4.0 adds revision-bound approval recovery, graph settlement and retained-host recovery, with resource and attempt accounting. Back up persisted state and stop older workers before upgrading. Filesystem and SQLite paused-workflow upgrade, restart and recovery checks passed. Opt-in graph/operator state remains bound to its original source and dependency identities; automatic cross-version graph migration is not supported. Follow the [release and upgrade evidence](https://github.com/kujolang/dispatch/blob/v1.4.0/docs/RELEASE_1_4_0.md).
