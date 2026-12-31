---
title: Presentations
seo_title: "Kujo Presentations 0.4.1 — Build and Upgrade Slide Decks"
description: Presentations 0.4.0 adds 102 new decks to the four original demos. Explore 106 browser-native decks, download the source, or upgrade to SiteKit 1.3.0.
template: docs
section: Showcases
nav_title: Presentations
order: 45
audience: developer
difficulty: intermediate
status: preview
version: "0.4.1"
last_updated: "2026-12-31"
scope: optional presentation package
source_repo: presentations
previous: /showcases/ssg/
next: /showcases/totalrecall/
tags: [showcase, presentations, slides, publishing, sitekit]
---

[Install Kujo 1.12.0](/install/) and check the requirements for [presentations v0.4.1](https://github.com/kujolang/presentations/releases/tag/v0.4.1). Source preview only. Deployment and human accessibility and language acceptance remain unverified.

Kujo Presentations turns structured deck source into a browser-native static site. Each deck gets numbered slide URLs, an overview, a reading edition, print and PDF output, and an optional presenter console. The source stays in normal files instead of a proprietary presentation format.

## Explore the 106 decks

Presentations 0.4.0 adds **102 new decks** across 11 collections. Together they contain 1,354 slides. The four original demos keep their URLs, bringing the [live gallery](https://presentations.kujolang.ai/) to **106 decks**.

Compare the [Northline HVAC proposal](https://presentations.kujolang.ai/northline-hvac/) with the [Brassline Plumbing proposal](https://presentations.kujolang.ai/brassline-plumbing/), or [download the 40-second reel](https://github.com/kujolang/presentations/releases/download/v0.4.0/Kujo-Presentations-102.mp4) to see one slide from each new deck.

## Earlier downloads for 0.4.0

- [Source ZIP](https://github.com/kujolang/presentations/releases/download/v0.4.0/Presentations-0.4.0-source.zip) includes the editable decks and artwork. The smaller Kennel package includes the authoring tools and starters only.
- [Static site ZIP](https://github.com/kujolang/presentations/releases/download/v0.4.0/Presentations-0.4.0-site.zip) contains the built gallery. Serve it at the root of an HTTP site.
- [SHA-256 checksums](https://github.com/kujolang/presentations/releases/download/v0.4.0/SHA256SUMS.txt) let you verify both archives.

## Use it when…

You need a deck that can be reviewed in Git, hosted as static files, read without the slide canvas, and extended with local themes, layouts, or motion.

## Interface overview

| Surface | What is available |
| --- | --- |
| Authoring | `deck.json`, `BRIEF.md`, local assets, deck themes, ten reusable layouts, and purpose-specific starters |
| Generated site | Overview, numbered slide routes, linked thumbnails, reading edition, print route, and a themed 404 page |
| Viewer | Keyboard and touch navigation, history, slide-only fullscreen, reduced-motion support, and optional local Motion bundles |
| Presenter tools | Current and next slide previews, audience-window control, timer, direct slide selection, and private notes loaded in the presenter tab |
| Review | Ready checks, Chromium inspection, slide screenshots, accessibility checks, geometry checks, and host verification |

## Main workflows

- Start from the `investor`, `live-talk`, or `sales` starter, then replace every placeholder with sourced facts and approved media.
- Run the ready check before building so unfinished placeholders fail early.
- Build the deck into static HTML, CSS, images, fonts, and SVG, then review the overview, slide routes, reading edition, and print output.
- Inspect the generated deck in Chromium and test the deployed host separately before presenting or sharing it.

## Five-minute example

Install Git, Kujo 1.5 or later, and a patched Node release (22.23.4+, 24.22.1+ or 26.12.1+). Run these commands in a new directory.

```bash
git clone --branch v0.4.1 --depth 1 https://github.com/kujolang/presentations.git
cd presentations
npm ci
npm run deck -- start investor my-pitch --title "My company"
```

The command creates `decks/my-pitch/`, installs the pinned SSG and SiteKit dependencies, builds the deck, and starts a local preview. The starter is a draft: replace its placeholders before you treat it as ready.

## Build the full gallery

Stop the preview with Ctrl+C. From the repository root, run the following commands and open `http://127.0.0.1:8089/`.

```bash
npm run deck -- setup
npm run build:site
node scripts/serve-showcase.mjs .build/public-site 8089
```

The new decks use [showcase source files](https://github.com/kujolang/presentations/blob/v0.4.0/docs/showcase-authoring.md) in `showcase/content/` and `showcase/art/`. The three starters use `deck.json`. Choose the format that matches the deck you want to edit.

## Upgrade to SiteKit 1.3.0

Back up your projects, private notes and untracked assets. Keep your previous build online while you test. For a clean 0.3.1 checkout, stop any builds, confirm that `git status --short` prints nothing and save the commit ID from the first command.

```bash
git rev-parse HEAD
git fetch origin tag v0.4.1
git switch --detach v0.4.1
npm ci
npm run upgrade:sitekit
npm run deck -- doctor
```

The upgrade saves the previous managed SiteKit checkout in `.deps/site-kit.pre-0.4.0`. It leaves sibling repositories alone. If you have local edits, use the [side-by-side upgrade and rollback guide](https://github.com/kujolang/presentations/blob/v0.4.0/docs/upgrade.md). Rebuild your decks and compare routes, themes, print output and keyboard navigation before switching hosts.

## What you get

The package keeps slides as real static pages. Overview and reading routes work without JavaScript. The viewer adds shortcuts, fullscreen, and optional motion while preserving normal links and history. A repeatable Chromium export can produce a visual PDF; the HTML reading edition remains the accessible, reflowing version.

Agents can use the repository's `CREATE_A_DECK.md`, starter catalog, JSON Schema, layout limits, and readiness checks. Those contracts help an agent build within the supported system, but they do not verify claims, approve media, or judge the story.

## How it fits

Presentations is an optional layer on [SSG](/showcases/ssg/) and SiteKit. SSG supplies static routes and asset copying. SiteKit supplies tokens, layout utilities, controls, and focus styles. Presentations owns slide layouts, validation, canvas geometry, controls, presenter tools, and motion. Neither upstream project depends on it.

Explore the [live presentation examples](https://presentations.kujolang.ai/) to see the generated output.

## Boundaries

Version 0.4.0 is a preview distributed as source through GitHub releases; it is not published to npm. Native authoring and build tools are verified on macOS and Linux, not Windows. Automated browser and accessibility checks do not replace human screen-reader, language, or presentation review.

Generated decks are static files. Presentations does not provide accounts, tenant isolation, hosted rendering, or server-side access control. Use a trusted build workspace, keep private files outside the published asset tree, and put confidential decks behind host-level authentication.

## Reference

- [Kujolang.ai Presentations showcase](https://kujolang.ai/ecosystem/presentations/)
- [Presentations repository](https://github.com/kujolang/presentations)
- [Presentations 0.4.0 release](https://github.com/kujolang/presentations/releases/tag/v0.4.0)
- [Getting started](https://github.com/kujolang/presentations/blob/v0.4.0/docs/getting-started.md)
- [Authoring guide](https://github.com/kujolang/presentations/blob/v0.4.0/docs/authoring.md)
- [Feature and presenter-tool guide](https://github.com/kujolang/presentations/blob/v0.4.0/docs/presentation-features.md)
- [Support matrix](https://github.com/kujolang/presentations/blob/v0.4.0/docs/support-matrix.md)
