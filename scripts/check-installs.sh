#!/usr/bin/env bash
# Installs every plugin with Claude Code and Copilot CLI from the last commit in this
# checkout, and fails if either CLI reports a skill count other than skill-counts.json.
set -euo pipefail
cd "$(dirname "$0")/.."

catalog=.claude-plugin/marketplace.json
repo_url=https://github.com/leantechniques/skills.git

bad_links=$(jq -r '.plugins[] | select(.source | type == "object")
  | select(.source.source != "url" or (.source.sha // "" | test("^[0-9a-f]{40}$") | not)) | .name' "$catalog")
if [[ -n $bad_links ]]; then
  echo "FAIL: links must use \"source\": \"url\" and a full 40-character sha: $bad_links"
  exit 1
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export CLAUDE_CONFIG_DIR=$tmp/claude COPILOT_HOME=$tmp/copilot GIT_CONFIG_GLOBAL=$tmp/gitconfig
mkdir "$CLAUDE_CONFIG_DIR" "$COPILOT_HOME"
# Both CLIs see the real URL, but git reads this checkout. No token or push needed.
git config --file "$GIT_CONFIG_GLOBAL" url."file://$PWD".insteadOf "$repo_url"

claude plugin marketplace add "$repo_url"
copilot plugin marketplace add "$repo_url"

failed=0
for name in $(jq -r '.plugins[].name' "$catalog"); do
  want=$(jq --arg n "$name" '.[$n]' scripts/skill-counts.json)
  claude plugin install "$name@leantechniques" || failed=1
  copilot plugin install "$name@leantechniques" || failed=1
  in_claude=$(claude plugin details "$name@leantechniques" | sed -n 's/^ *Skills (\([0-9]*\)).*/\1/p') || failed=1
  in_copilot=$(copilot skill list --json | jq --arg p "/leantechniques/$name/" '[.[] | select(.path | contains($p))] | length') || failed=1
  echo "$name: expected $want, Claude Code $in_claude, Copilot CLI $in_copilot"
  [[ $in_claude == "$want" && $in_copilot == "$want" ]] || failed=1
done

if ((failed)); then
  echo "FAIL: an install failed or a skill count is wrong (see scripts/skill-counts.json)"
  exit 1
fi
