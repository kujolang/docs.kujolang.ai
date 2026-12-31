---
title: PatchBrief
seo_title: "PatchBrief: Git Diff Summaries and Handoffs"
description: Turn a diff into a reviewable summary and handoff.
template: docs
section: Tools
nav_title: PatchBrief
order: 180
audience: developer
difficulty: beginner
status: local scope verified
version: "1.0.4"
last_updated: "2026-12-31"
scope: local-first
source_repo: patchbrief
previous: /tools/changebucket/
next: /tools/concord/
tags: [tool, review, diff]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [patchbrief v1.0.4](https://github.com/kujolang/patchbrief/releases/tag/v1.0.4).


## Use it when…

The implementation is done and a reviewer needs the intent, changed files, risk, and test evidence in one compact brief.

## Interface overview

| Surface | What is available |
| --- | --- |
| Summary | `summarize` for intent, changed files, risk, and diff statistics |
| Tests | `suggest-tests` for evidence matched to the change |
| Handoff | `handoff` for an implementation-to-reviewer brief |
| Formats | Human-readable output or structured JSON with optional pretty printing |

## Main workflows

- Summarize the current diff before asking another person or agent to review it.
- Generate test suggestions, then record which checks actually ran rather than treating suggestions as proof.
- Produce a compact handoff after implementation and verification are complete.
- Use JSON output when another tool needs to consume the brief deterministically.

## Five-minute example

```bash
kujo run patchbrief.kujo -- summarize
kujo run patchbrief.kujo -- summarize --format json --pretty
```

## What you get

A structured diff summary, reviewer notes, changed-file risk, and a handoff artifact.

## How it fits

Add [ChangeBucket](/tools/changebucket/) for footprint and [Concord](/tools/concord/) for drift.

## Boundaries

This remains preview/dogfood wording until broader release proof is available.

## Reference

See the [PatchBrief repository](https://github.com/kujolang/patchbrief).

## October 14 release update

Bounded direct Git execution, disabled external diff/textconv, literal path handling and portable timestamps improve review consistency.
