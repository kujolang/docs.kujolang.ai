#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SSG_ROOT="${SSG_ROOT:-$ROOT/../ssg}"
cd "$ROOT"

if command -v node >/dev/null 2>&1; then
	node --test tests/docs-search.test.cjs
fi

python3 scripts/build_site.py --site-url https://docs.kujolang.ai
bash "$SSG_ROOT/scripts/validate-generated-output.sh" output
bash scripts/verify-agent-platform-docs.sh output

python3 tests/seo-contract.py output
