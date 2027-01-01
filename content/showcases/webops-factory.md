---
title: WebOps Factory
seo_title: "WebOps Factory 0.2.0 | Inspect a static site and verify repairs"
description: Inspect a static export without a model login, compare changes and review a repair candidate with screenshots and a patch.
template: docs
section: Showcases
nav_title: WebOps Factory
order: 50
audience: developer
difficulty: intermediate
status: local scope verified
version: "0.2.0"
last_updated: "2026-12-31"
scope: local static website inspection and human review
source_repo: webops-factory
tags: [showcase, webops, evidence, review]
---

[WebOps Factory v0.2.0](https://github.com/kujolang/webops-factory/releases/tag/v0.2.0) checks a static website on a local copy. You can inspect a site without signing in, compare two snapshots and give a reviewer a patch with the evidence behind it. The factory leaves your original export unchanged and stops before deployment.

## Inspect a sample site

Use macOS or Linux with Git, Python 3.10 or newer and Node 26.12.1 or later in the 26.x series. Setup downloads pinned dependencies, including Kujo 1.12.0 and Chromium. Linux may require additional browser libraries.

```sh
git clone --branch v0.2.0 https://github.com/kujolang/webops-factory.git
cd webops-factory
npm ci
npm run setup
python3 src/factory.py inspect examples/docs.json
npm start
```

Open `http://127.0.0.1:4383` to review the run. Check which pages were imported, crawled and rendered. A page missing from the next snapshot does not count as a resolved issue. For a smaller browser memory footprint, set `WEBOPS_BROWSER_WORKERS=1` before inspection. The same checks run sequentially.

## Review a candidate

In a second terminal in the checkout, run the supplied owner-authored example.

```sh
python3 src/factory.py propose examples/docs.json --values examples/owner.json --author Owner
```

Review the candidate, screenshots and patch. The four repair types cover titles, descriptions, missing image alternatives and broken local file links. SiteProbe, Lens and ContentGraph provide evidence. Other observations may require manual work. An authored candidate still needs independent review and an owner decision.

## Use your own export

Follow the [operator handbook](https://github.com/kujolang/webops-factory/blob/v0.2.0/docs/OPERATOR.md) for site profiles, comparison exit codes, optional SearchBridge imports, read-only MCP tools and portable evidence. Keep run directories private because they can contain site text and screenshots. Live specialist proposals require separate authorization and a Codex account. Review the outbound context before enabling them.

See the [qualification record](https://github.com/kujolang/webops-factory/blob/v0.2.0/docs/QUALIFICATION.md) and the [WebOps Factory overview](https://kujolang.ai/ecosystem/webops-factory/).
