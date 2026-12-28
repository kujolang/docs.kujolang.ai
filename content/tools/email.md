---
title: Kujo Email
seo_title: "Kujo Email 0.1.0 — Run a local receipt retry test"
description: Submit a receipt twice with the same idempotency key, check the queue and interpret Email Doctor diagnostics in the local developer preview.
template: docs
section: Tools
nav_title: Kujo Email
order: 266
audience: developer
difficulty: intermediate
status: developer preview
version: "0.1.0"
last_updated: "2026-12-28"
scope: local transactional email and queue inspection
source_repo: email
tags: [tool, email, smtp, mcp]
---

[Kujo Email 0.1.0](https://github.com/kujolang/email/releases/tag/v0.1.0) lets you test transactional email locally. This exercise simulates a checkout retry after a lost response. You need [Kujo 1.11.0](/install/), Git and a shell. Use a fresh checkout with no live delivery settings.

## Initialize a local queue

```sh
git clone --depth 1 --branch v0.1.0 https://github.com/kujolang/email.git
cd email
export KUJO_EMAIL_STATE_DIR="$PWD/.email"
./bin/kujo-email init example.com
./bin/kujo-email migration status
```

Keep the same shell open so every command uses the same state directory.

## Retry a receipt

```sh
for attempt in 1 2; do
  ./bin/kujo-email send --from billing@example.com --to customer@example.net --kind transactional --subject Receipt --text 'Thanks for your order' --idempotency-key order-123
done
./bin/kujo-email queue status
```

Compare `data.message_id` in the two responses. Both should identify the same message. In a fresh queue, `data.states` should contain one `QUEUED` entry with `count` equal to 1 and `data.live_delivery_enabled` should be false. A queued message confirms local acceptance. It tells you nothing about inbox delivery.

Reuse the key only for an identical request. Give a different order its own key.

## Check the adapter and delivery boundary

```sh
./bin/kujo-email-mcp --self-check
kujo doctor email --json
```

The adapter self-check reports 10 tools and `network_started: false`. Doctor should return exit code 1, `SECURITY_FAILED` and `production_send_enabled: false` for this example domain. Leave the public checks unmet during local testing. If Doctor cannot find the profile, run it from the Email checkout.

The [public catalog](https://mcp.kujolang.ai/mcp) provides read-only discovery. Operating your own queue requires the [local Email adapter](https://github.com/kujolang/email/blob/v0.1.0/docs/MCP.md) and a scoped credential.

## Next steps

- [Review the preview scope](https://kujolang.ai/ecosystem/email/) and [production limits](https://github.com/kujolang/email/blob/v0.1.0/docs/PRODUCTION_READINESS.md).
- [Connect a Kujo, Python or TypeScript client](https://github.com/kujolang/email/blob/v0.1.0/docs/SDK.md).
- [Practice MCP authorization](https://kujo.robertdevore.com/course/mcp-interoperability/) before granting an agent access.
