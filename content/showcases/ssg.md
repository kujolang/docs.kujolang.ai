---
title: SSG
seo_title: "Kujo SSG: Markdown-to-Static-Site Publishing"
description: Deterministic Markdown-to-site publishing with templates, feeds, sitemap, and llms.txt.
template: docs
section: Showcases
nav_title: SSG
order: 40
audience: developer
difficulty: intermediate
status: local scope verified
version: "1.3.1"
last_updated: "2027-01-01"
scope: local-first
source_repo: ssg
previous: /showcases/ai-chat/
next: /showcases/presentations/
tags: [showcase, static, publishing]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [ssg v1.3.1](https://github.com/kujolang/ssg/releases/tag/v1.3.1).


## Use it when…

You need a transparent, deterministic static publishing pipeline whose content, templates, assets, and generated outputs stay visible.

## What changed in the 1.3 series

SSG 1.3.1 excludes the promotional film and soundtrack from Kennel downloads.

Use `--content-schema <file>` to check frontmatter and `--taxonomy-archives` to publish paginated taxonomy pages. Enable `--llms-full` for eligible Markdown bodies or `--generate-agents` to maintain a marked block in AGENTS.md. Watch mode reuses unchanged post renders. Agent inspection and export support up to 50,000 files.

## Interface overview

| Surface | What is available |
| --- | --- |
| Inputs | Markdown content, YAML/JSON config, templates, assets, and custom collections |
| Build | Output/content/template overrides, draft previews, minification, aliases, and parallel shards |
| Publishing | Clean routes, feeds, sitemap, robots, `llms.txt`, local search, SEO, and social metadata |
| Browser agents | Default-on static WebMCP; four public read-only tools |
| Local agents | Ability pack 1.0.0: ten bounded workflows with approved, idempotent writes |
| Extensions | Reusable docs starter, template overrides, fonts, image mirroring, and DocGen bridge |

## Main workflows

- Scaffold a config, add Markdown and templates, then build through the standard Kujo VM path.
- Override site URL and output directory for preview or production without changing file defaults.
- Validate generated links, metadata, XML, and assets before serving the static output.
- Use the DocGen bridge or custom collections when source docs need first-class routes and navigation.

## Five-minute example

```bash
npm ci --ignore-scripts
kujo run build.kujo -- --site-url https://example.com
bash scripts/validate-generated-output.sh output
kujo serve output --port 8080
```

## Upgrade and integration notes

Minified builds require esbuild 0.28.2. The repository and packaged docs starter include its npm lockfile; run `npm ci --ignore-scripts` before building. For standalone sites without a manifest, run `npm install --prefix . --save-dev --save-exact --ignore-scripts esbuild@0.28.2`. Alternatively, set `SSG_ESBUILD_BIN` to that version's native executable. `minify: false` requires no minifier. Parser errors fail the build instead of publishing corrupted assets.

Remote image mirroring requires `--download-remote-images`; private destinations additionally require `--allow-private-remote-images` in a trusted local workflow. Symlink escapes and unsafe font input are rejected.

The DocGen bridge follows the builder's resolved configuration and runs repository checks before the final requested build. `--repository-check-timeout <seconds>` gives repository CI a separate 1–86400 second budget, defaulting to 3600. Complete stdout/stderr remain under `<docgen-out>/ci-<unique-id>/`; include them in your artifact-retention policy. Individual build commands retain their five-minute deadline.

## What you get

Markdown routes, custom collections, templates, local search, feeds, sitemap, robots, `llms.txt`, and validation scripts.

## Browser agents and local execution

WebMCP emits `.well-known/kujo-site-index.json` and a same-origin adapter exposing `get_site_info`, `search_site`, `list_content`, and `get_content`. It needs no server after deployment and leaves unsupported browsers unchanged. To omit both artifacts:

```bash
kujo run build.kujo -- --site-url https://example.com --no-webmcp
```

Or set `webmcp: false` in the site config. Drafts never enter the public index, including preview builds. `search_exclude: true` removes search visibility but does not restrict list or exact retrieval. `nav_hide` only affects navigation.

The executable local Ability pack covers project/source inspection, validation, full and sharded builds with approved draft previews, output inspection, comparison, deployment readiness, and deterministic artifact export. Pack 1.0.0 and its pinned Ability 1.0.1 dependency are versioned independently of SSG 1.3.1. Writes require explicit approval and keyed idempotency. MCP hosts bind these operations in a trusted local process or authenticated gateway; generated pages cannot execute them. No publish or deploy Ability is included.

See the [WebMCP guide](https://github.com/kujolang/ssg/blob/v1.3.1/docs/webmcp.md) and [Ability integration](https://github.com/kujolang/ssg/blob/v1.3.1/docs/ability-integration.md).

## How it fits

This docs site uses the reusable SSG docs starter and vendors the Kujo Site Kit assets directly.

## Boundaries

SSG is a generator, not a hosted publishing service or a guarantee of SEO/accessibility outcomes. Review generated output.

## Reference

See the [SSG repository](https://github.com/kujolang/ssg) for config fields, CLI flags, and starter structure.
