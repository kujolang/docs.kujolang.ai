---
title: Quickstart
seo_title: "Kujo Quickstart: Run Your First Program"
description: Create one Kujo file, run it with the VM-first runtime, and check the source.
seo_description: "Write, check, and run your first Kujo program. Then scaffold a project and use the CLI to format and lint your code."
custom_url: quickstart
template: docs
section: Start here
nav_title: Quickstart
order: 30
audience: beginner
difficulty: beginner
status: stable
version: current
last_updated: 2026-08-23
previous: /install/
next: /choose-a-path/
prerequisites:
  - Kujo CLI on PATH
  - A writable terminal workspace
estimated_time: 5 minutes
tags: [quickstart, cli, runtime]
---


Make the smallest useful Kujo program before opening the ecosystem directory.

## Create `hello.kujo`

```kujo
message := "hello from Kujo"
print(message)
```

## Run and check it

```bash
kujo run hello.kujo
kujo check hello.kujo
```

`kujo run` uses the VM-first runtime. The interpreter is available when you need a compatibility or debugging path:

```bash
kujo run hello.kujo
```

## Create a project

```bash
kujo init --dir hello-kujo --name hello-kujo
cd hello-kujo
kujo run src/main.kujo
```

The generated project gives you `kujo.toml` and `src/main.kujo`; keep `kujo check`, `kujo format`, and `kujo lint` in the edit loop.

## Next step

Use [Choose a path](/choose-a-path/) when you know what you want to build, or continue with [Language basics](/learn/language-basics/).
