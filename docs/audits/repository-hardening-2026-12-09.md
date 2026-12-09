# Documentation search hardening

Reviewed `main` at `946bd821087baaccef0409e05b61e8e90da49ab4`. Verified code commit is `51fcf87526c114d704015d920bee21211fa99fa8`. The site publishes language and ecosystem documentation. The build uses Kujo 1.10.0. The browser search is local and uses a generated JSON index.

| ID | Priority | Area | Finding and action | Status |
| --- | --- | --- | --- | --- |
| SEARCH-01 | P2 | Request and parsing efficiency | Every page load requested and parsed the generated index before any search. The browser now waits for the first nonempty query, coalesces pending loads, and reuses a successful load. An error is shown distinctly from an empty result, and subsequent input can retry. | Fixed |

The same synthetic browser fixture measured one index request before any search on the baseline and zero on the revised code. The generated index is 107,724 bytes on disk for this corpus. These are request counts and uncompressed artifact bytes. Network transfer after caching and actual page load time were not measured. A search still requests the same payload. Matching, ranking, result limits, the index schema, documented paths and build requirements are unchanged.

The review traced search initialization, query matching, result rendering, request lifecycle, and generated index validation. Search remains same-origin and has no provider dependencies or model context. The new request behavior is exercised by Node's built-in test runner through the existing verification script when Node is installed. No coordination with a downstream site is needed.

| Command | Before | After |
| --- | --- | --- |
| `node --test tests/docs-search.test.cjs` | Both new regressions failed on the baseline | 2 passed |
| `bash tests/site-contract.sh` | Passed | Passed |
| `git diff --check` | Clean checkout | Passed |
