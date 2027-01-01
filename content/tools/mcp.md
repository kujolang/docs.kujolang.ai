---
title: MCP
seo_title: "Kujo MCP: Generate and Configure MCP Servers"
description: Generate guarded MCP servers with roots, limits, auth, and safety tiers.
template: docs
section: Tools
nav_title: MCP
order: 70
audience: developer
difficulty: advanced
status: local scope verified
version: "1.3.4"
last_updated: "2026-12-31"
scope: local-first
source_repo: mcp
previous: /tools/dispatch/
next: /tools/rag/
tags: [tool, mcp, integrations]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [mcp v1.3.4](https://github.com/kujolang/mcp/releases/tag/v1.3.4).


## Use it when…

An agent needs a deliberate server boundary for tools or resources with roots, limits, auth, and a visible safety tier.

## Interface overview

| Surface | What is available |
| --- | --- |
| Generator | `make <repo>` with output and artifact-directory controls |
| Profiles | Repo-specific discovery plus profile-only or artifacts-only generation |
| Contracts | `mcp-server.json`, tool/resource registries, and `mcp.manifest.json` |
| Safety | Roots, auth metadata, safety tiers, validation, dry-run, and no-AI mode |

## Main workflows

- Inspect a repository and generate an MCP server scaffold matched to its visible capabilities.
- Review tool and resource registrations before exposing them to an agent client.
- Use dry-run and validation modes to check the generated profile without mutating the target.
- Keep high-risk operations behind explicit authentication, roots, and safety-tier policy.

## Five-minute example

```bash
kujo run mcp.kujo -- make ./repo-folder --dry-run
kujo run mcp.kujo -- make ./repo-folder --validate
```

## What you get

A repo-specific MCP scaffold, manifest, tool/resource registry, and safety metadata.

## How it fits

Pair MCP with [Agents SDK](/tools/agents-sdk/) and [Scent](/tools/scent/) before exposing context.

## Boundaries

This is a guarded local/server scaffold, not managed enterprise infrastructure.

## Reference

See the [MCP repository](https://github.com/kujolang/mcp).

## Portable operation contracts

Use [Ability](/tools/ability/) to preserve an operation’s identity, schemas, effects, and retry semantics across application and agent surfaces. Its SDK previews and fixture development kit help check contracts; the application retains execution authority.

## Public catalog and application gateways

[Kujo MCP server 0.3.0](https://github.com/kujolang/kujolang-mcp/releases/tag/v0.3.0) is a hosted preview with nine tools, 14 resources and three prompts. Add `https://mcp.kujolang.ai/mcp` as a remote Streamable HTTP server in your MCP client. No account or API key is required.

### Try a first run

Ask your agent to call `get_kujo_quickstart` with `{"recipe":"hello-world"}`. Save the supplied file in a fresh directory, run the command locally and check for `Hello, Kujo!`. The server never installs software or executes commands.

Pass `{}` to browse all seven recipes. Choose Hello World, a REST API, a static site, local document Q&A, agent approval, deterministic evaluation or a WebOps accessibility review. Each includes prerequisites, pinned sources and expected results. Check `recipe_package_version` because a demo can use an earlier package release.

### Choose a tool

- **Discover** with `get_kujo_overview` and `list_ecosystem`. Pass `next_cursor` back as `cursor` with the same filters until `has_more` is false.
- **Find a package** with `search_kujo_catalog` and inspect it with `get_catalog_item`.
- **Plan a project** with `recommend_kujo_stack`. Ask for a REST API to see the primary project, optional skill and matching recipe. Unreviewed candidates are labeled separately.
- **Check setup** with `get_installation` or get a runnable example with `get_kujo_quickstart`.
- **Look up code** with `search_kujo_docs`. Try `{"query":"CSV","kujo_version":"1.12.0"}`. The index covers syntax, files, CSV, packages and troubleshooting. Other versions return an unverified result.
- **Explore website workflows** with `list_webops_capabilities`.

Resource clients can read the overview, three catalog collections, installation and safety guidance, the quickstart index and individual recipes. The prompts are `choose_kujo_stack`, `plan_kujo_adoption` and `discover_webops`.

### Connection and scope

The public endpoint at `https://mcp.kujolang.ai/mcp` is a separate read-only catalog of Kujo projects, skills, workflows, installation guidance, and release boundaries. Its catalog revision identifies the deployed snapshot; its service version is not the programming-language version. Use `get_catalog_item` with `slug: "kujo"` for the runtime release, and `get_installation` for the `core`, `agent`, `ai`, `quality`, `showcases`, or `operating` profile.

For [Kujo Email](/tools/email/), call `get_catalog_item` with `{"slug":"email"}` in your MCP client. The result identifies the preview and its installation command. To browse in a web browser, open the [catalog guide](https://github.com/kujolang/kujolang-mcp). The MCP endpoint accepts protocol requests over POST.

The latest published MCP framework release is [1.3.4](https://github.com/kujolang/mcp/releases/tag/v1.3.4). Its application Ability gateways, host certification receipts, and operator controls remain separate from public catalog discovery. Certification applies to the exact tested source revisions and host tiers; newer Agents SDK or Kujo Pi source changes are not automatically certified by older receipts.

## Version 1.3.3 and Kujo 1.7

MCP 1.3.3 targets Kujo 1.7.0 and retains the first-class `kujo mcp make` workflow, standard MCP JSON-RPC methods, fail-closed generated-server configuration, bounded repository scans and audit-safe operation metadata. The portable `kujo-ability` host package includes the executable bridge plus Codex, Copilot, Cursor, VS Code and generic MCP configuration. Opt-in local STDIO Ability handoffs retain one-use host admission and bounded evidence references. Lost completion remains uncertain until the effect owner verifies it; Dispatch alone decides replay.

See the [1.3.3 release](https://github.com/kujolang/mcp/releases/tag/v1.3.3) for the exact source and release evidence. Assurance beta remains opt-in, required/deny and single-effect; controlled handoffs remain alpha. These package releases do not stabilize remote trust or participant SDKs.

## October 14 release update

Windows canonical path-boundary comparisons now admit valid in-root operations while preserving traversal, sibling-prefix and read-only guards. The framework requires Kujo 1.7.0; the unchanged portable Ability bridge remains 1.3.1.
