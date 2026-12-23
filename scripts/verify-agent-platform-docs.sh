#!/usr/bin/env bash
set -euo pipefail

output_dir="${1:-output}"

require_file() {
  if [[ ! -f "$output_dir/$1" ]]; then
    printf 'missing generated file: %s\n' "$1" >&2
    exit 1
  fi
}

require_text() {
  local file="$1"
  local text="$2"
  if ! grep -Fq -- "$text" "$output_dir/$file"; then
    printf 'missing expected text in %s: %s\n' "$file" "$text" >&2
    exit 1
  fi
}

reject_text() {
  local file="$1"
  local text="$2"
  if grep -Fq -- "$text" "$output_dir/$file"; then
    printf 'unexpected text in %s: %s\n' "$file" "$text" >&2
    exit 1
  fi
}

for route in \
  build/owned-agent-projects/index.html \
  build/agent-profiles/index.html \
  build/agent-credentials/index.html \
  build/agent-operations/index.html; do
  require_file "$route"
done

for route in \
  start-here/index.html \
  build/owned-agent-projects/index.html \
  tools/kujo/index.html; do
  reject_text "$route" 'class="docs-eyebrow"'
  reject_text "$route" 'docs-badge-section'
done

require_text "install/index.html" "https://kujolang.ai/install.sh"
require_text "install/index.html" "--group agent"
require_text "build/owned-agent-projects/index.html" "kujo agent new my-agent --profile basic --install"
require_text "build/owned-agent-projects/index.html" "kujo doctor agent --deep"
require_text "build/owned-agent-projects/index.html" '<p>An Agent Project keeps the agent in your repository. Its instructions, model preference, skills, tools, knowledge, policies, workflows, evaluation, exact dependency pins, and runtime boundaries remain reviewable files instead of hidden hosted state.</p>'
require_text "build/owned-agent-projects/index.html" '<p>The working sources are the <a href="https://github.com/kujolang/kujo/tree/main/examples/owned-agent-project">self-hosted example</a>, the <a href="https://github.com/kujolang/kujo-workflows/tree/main/owned-agent-project">lifecycle workflow</a>, and the <a href="https://github.com/kujolang/kujo/blob/main/docs/BUILD_AN_AGENT.md">implementation guide</a>.</p>'

for profile in basic tools knowledge workflow hardened observable full; do
  require_text "build/agent-profiles/index.html" "<code>${profile}</code>"
done

require_text "build/agent-credentials/index.html" "kujo agent auth set openai"
require_text "build/agent-credentials/index.html" "--from-stdin"
require_text "build/agent-credentials/index.html" "--from-env"
require_text "build/agent-credentials/index.html" "--project"
require_text "build/agent-credentials/index.html" "--name LINEAR_API_TOKEN"
require_text "build/agent-credentials/index.html" '<td>Current process environment</td>'
require_text "build/agent-credentials/index.html" '<td>Owner-only, Git-ignored project <code>.env.local</code></td>'
reject_text "build/agent-credentials/index.html" '<p>1. the current process environment;</p>'

require_text "build/agent-operations/index.html" "kujo agent inspect"
require_text "build/agent-operations/index.html" "kujo agent run"
require_text "build/agent-operations/index.html" "kujo agent eval"
require_text "build/agent-operations/index.html" "--workcell"
require_text "build/agent-operations/index.html" '<p>The fixture path remains deterministic. A live provider run uses the configured model and the credential resolution rules described in <a href="/build/agent-credentials/">Agent Credentials</a>.</p>'
require_text "build/ai-and-agents/index.html" '<a href="/build/owned-agent-projects/">Agent Projects</a>'
require_text "tools/kujo/index.html" '<a href="/build/owned-agent-projects/">Agent Projects guide</a>'

for route in \
  build/owned-agent-projects/index.html \
  build/agent-profiles/index.html \
  build/agent-credentials/index.html \
  build/agent-operations/index.html \
  build/ai-and-agents/index.html \
  tools/kujo/index.html; do
  if grep -Eq '\[[^]]+\]\([^)]*\)' "$output_dir/$route"; then
    printf 'unrendered Markdown link in %s\n' "$route" >&2
    exit 1
  fi
done

require_text "sitemap.xml" "/build/owned-agent-projects/"
require_text "sitemap.xml" "/build/agent-profiles/"
require_text "sitemap.xml" "/build/agent-credentials/"
require_text "sitemap.xml" "/build/agent-operations/"
require_text "llms.txt" "Repository-owned Agent Projects"
require_text ".well-known/kujo-site-index.json" "owned-agent-projects"
require_text ".well-known/kujo-site-index.json" "agent-credentials"
require_text "build/owned-agent-projects/index.html" "data-kujo-webmcp"
require_text "build/publishing-house-operator/index.html" "Configure live execution"
require_text "build/publishing-house-operator/index.html" "PUBLISHING_HOUSE_PHASE_ADAPTER"
require_text "build/publishing-house-operator/index.html" "--json resume ITEM_ID"
require_text "build/publishing-house-operator/index.html" "kujo-workflows 0.4.0"
require_text "build/editorial-publishing/index.html" "kujo-workflows 0.4.0"
require_text "collections/workflows/index.html" "44 local workflows"
require_text "collections/workflows/index.html" "Owned Agent Project workflow"
reject_text "build/publishing-house-operator/index.html" "fixture-operational"
require_text "assets/js/docs.js" "updateScrollableBlocks"
require_text "assets/js/docs.js" "pre, .docs-body table"

require_file "tools/paperclip/index.html"
require_text "tools/paperclip/index.html" "npx paperclipai plugin install @kujolang/paperclip"
require_text "tools/paperclip/index.html" "kujolang.paperclip:get-context-content"
require_text "tools/paperclip/index.html" "paperclipai/paperclip/pull/12745"
require_text "ecosystem/tooling/index.html" 'href="/tools/paperclip/"'
require_text "sitemap.xml" "/tools/paperclip/"
require_text "llms.txt" "Kujo for Paperclip"
require_text ".well-known/kujo-site-index.json" "paperclip"
require_text "build/agent-operations/index.html" 'href="/review/" rel="next"'
require_text "build/agent-profiles/index.html" 'href="/tools/rag/"'
reject_text "build/agent-profiles/index.html" '/tools/rag-starter-kit/'
require_text "ecosystem/showcases/index.html" '<h1 id="showcase-directory">Showcase Directory</h1>'
require_text "ecosystem/showcases/index.html" 'href="/showcases/presentations/"'
require_text "showcases/presentations/index.html" '<h1 id="presentations">Presentations</h1>'
require_text "showcases/presentations/index.html" 'Kujo Presentations turns structured deck source into a browser-native static site.'
require_text "showcases/presentations/index.html" 'https://presentations.kujolang.ai/'
require_text "showcases/presentations/index.html" '102 new decks'
require_text "showcases/presentations/index.html" '106 decks'
require_text "showcases/presentations/index.html" 'SiteKit 1.3.0'
require_text "showcases/presentations/index.html" 'https://github.com/kujolang/presentations/releases/download/v0.4.0/Presentations-0.4.0-source.zip'
require_text "showcases/presentations/index.html" 'https://github.com/kujolang/presentations/releases/download/v0.4.0/Kujo-Presentations-102.mp4'
require_text "showcases/presentations/index.html" 'https://kujolang.ai/ecosystem/presentations/'
require_text "tools/index.html" 'Browse Kujo tools for agent development, workflow orchestration, software quality, publishing, and operations.'
require_text "index.html" 'width="32" height="32"'
require_file "assets/img/social/kujo-docs.jpg"

while IFS= read -r generated_page; do
  relative_page="${generated_page#${output_dir}/}"
  require_text "$relative_page" '<meta property="og:image" content="https://docs.kujolang.ai/assets/img/social/kujo-docs.jpg">'
  require_text "$relative_page" '<meta property="og:image:width" content="1200">'
  require_text "$relative_page" '<meta property="og:image:height" content="630">'
  require_text "$relative_page" '<meta name="twitter:image" content="https://docs.kujolang.ai/assets/img/social/kujo-docs.jpg">'
done < <(find "$output_dir" -type f -name '*.html' ! -path "$output_dir/assets/sitekit/recipes/*" | sort)

printf 'Agent platform documentation contract passed.\n'

# The released video guide must be discoverable and retain both entry points.
require_file "collections/video-skills/index.html"
require_text "collections/video-skills/index.html" "kinetic-release-drop"
require_text "collections/video-skills/index.html" "kujo-release-video"
require_text "collections/video-skills/index.html" "ElevenLabs"
require_text "collections/skills/index.html" "/collections/video-skills/"

# Release markers must come from the same definition on every rendered page.
python3 - "$output_dir" <<'PY'
import json
import sys
from datetime import date
from pathlib import Path
version = Path('VERSION').read_text().strip()
release = json.loads(Path('release.json').read_text())
d = date.fromisoformat(release['date'])
output = Path(sys.argv[1])
for page in output.rglob('*.html'):
    if page.is_relative_to(output / 'assets/sitekit/recipes'):
        continue  # Upstream runnable assets do not use the documentation shell.
    text = page.read_text()
    assert '@@DOCS_' not in text, f'unresolved release marker: {page}'
    assert f'Docs v{version}' in text, f'stale or missing footer: {page}'
home = (output / 'index.html').read_text()
assert f'Kujo Docs v{version}' in home
assert f'{d.strftime("%B")} {d.day}, {d.year}' in home
assert (output / 'ecosystem/releases/index.html').is_file()
print('docs release markers: all pages passed')
PY

# Current runtime release does not promote companion contracts.
require_text "tools/kujo/index.html" "1.11.0"
require_text "tools/kujo/index.html" "private/unpublished"
require_text "tools/kujo/index.html" "human adopter usability remains post-release validation"
require_text "install/index.html" "@kujolang/kujo-runtime@1.11.0"
require_text "install/index.html" "Windows x64"
reject_text "install/index.html" "v1.4.0</code> is the current stable release"

require_text "install/index.html" "<!--email_off-->"
reject_text "install/index.html" "&lt;!--email_off--&gt;"
reject_text "install/index.html" '<h1 id="kujo-1-8-0">'

# SSG release migration requirements remain visible and linked.
require_text "showcases/ssg/index.html" "https://github.com/kujolang/ssg/releases/tag/v1.2.2"
require_text "showcases/ssg/index.html" "npm ci --ignore-scripts"
require_text "showcases/ssg/index.html" "--repository-check-timeout"
require_text "ecosystem/releases/index.html" "https://github.com/kujolang/ssg/releases/tag/v1.2.2"

# Released OpenCode integration must be reachable, installable, and scope its evidence.
require_file tools/kujo-opencode/index.html
require_text tools/kujo-opencode/index.html 'npm install --global @kujolang/kujo-opencode@0.2.1'
require_text tools/kujo-opencode/index.html 'HTTP 403'
require_text ecosystem/tooling/index.html '/tools/kujo-opencode/'
require_text ecosystem/releases/index.html '/tools/kujo-opencode/'
require_text sitemap.xml '/tools/kujo-opencode/'
require_text tools/kujo-opencode/index.html '<!--email_off-->'
reject_text tools/kujo-opencode/index.html '&lt;!--email_off--&gt;'

python3 scripts/verify-sitekit.py

# Keep developer source releases distinct from the package install channels.
require_text tools/kujo-opencode/index.html 'https://github.com/kujolang/kujo-opencode/releases/tag/v0.2.2'
require_text tools/kujo-cmd/index.html 'npx @kujolang/kujo-cmd@0.3.2 setup'
require_text tools/kujo-pi/index.html 'pi install npm:@kujolang/kujo-pi@1.2.2'
require_text ecosystem/releases/index.html 'https://github.com/kujolang/kujo-openai/releases/tag/v0.1.0'
require_text ecosystem/releases/index.html 'https://github.com/kujolang/relay/releases/tag/v1.1.1'
