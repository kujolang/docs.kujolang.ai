---
title: How the runtime works
seo_title: "Kujo Runtime: VM Execution and Interpreter Fallback"
description: Understand Kujo VM execution, interpreter fallback, isolated imports, native scripting APIs, and platform requirements.
custom_url: runtime
template: docs
section: Learn Kujo
nav_title: Runtime
order: 20
audience: developer
difficulty: beginner
status: stable
version: current
last_updated: 2026-10-19
previous: /learn/language-basics/
next: /learn/capabilities/
tags: [runtime, vm, interpreter]
---


The normal path is the VM. It keeps the command developers use in production-like checks aligned with the command they use while learning.

```bash
kujo run app.kujo
```

Use the interpreter when a compatibility or debugging workflow calls for it:

```bash
kujo run app.kujo
```

The CLI also owns project initialization, checks, formatting, linting, packages, DocGen, and serving static output. That common surface is why the first-time path introduces the language before the larger ecosystem.


## Native scripting and installed tools

Introduced in Kujo v1.4.0, the runtime provides the runtime operations needed for package installers and command launchers written in Kujo. On Linux and macOS, `file_lock` and `file_unlock` coordinate cooperating processes, `path_owned` checks ownership, `symlink_atomic` publishes a command link, and `exec_process` replaces the launcher with an exact argument vector. These POSIX operations require their documented host capabilities; they are not Windows installer support or a sandbox.

Installed tools can opt into imports that do not search the caller's working directory or lockfile:

```bash
kujo run --isolated-imports /path/to/tool/main.kujo -- argument
```

`KUJO_ISOLATED_IMPORTS=1` enables the same mode for inherited launches. Entry and configured roots still apply; ordinary `kujo run` keeps its existing import behavior. Arguments, including empty strings, reach the program unchanged.

The runtime also provides bounded HTTP downloads, HTML and XML processing, JSON/JSONL artifacts, digests, and confined file publication. Callback and lexical-scope corrections keep VM and interpreter workflows consistent. See the [v1.9.0 changelog](https://github.com/kujolang/kujo/blob/v1.9.0/CHANGELOG.md) and [standard library contracts](https://github.com/kujolang/kujo/blob/v1.9.0/docs/STANDARD_LIBRARY.md) for exact signatures, limits, capabilities, and platform boundaries.

These runtime features support the native Kennel 1.1.0 client. Installing or upgrading Kujo does not install or release Kennel; follow the separate [Kennel guide](/tools/kennel/) for its current package workflow.

## Kujo 1.8 analysis and correctness

Version 1.8 shares optional program analysis between `kujo check` and the LSP, improves inference for destructuring, imports, structs, promises and callable aliases, and adds generator methods to structs. The VM and interpreter retain dynamic execution semantics, while parity and optimizer-safety regressions cover nested control flow, closures, generators and errors. The release passed native and npm clean-install checks on all five supported platforms. Use `kujo test --runtime vm`, `--runtime interpreter`, or `--runtime dual` to exercise the documented execution modes; this does not claim every possible program has universal parity. See [Kujo 1.8 and experimental ecosystem boundaries](/tools/kujo/).
