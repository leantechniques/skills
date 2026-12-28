#!/usr/bin/env bash
# Moves every third-party pin to the newest upstream commit and prints a diff link for each move.
set -euo pipefail
cd "$(dirname "$0")/.."

catalog=.claude-plugin/marketplace.json
links=$(jq -r '.plugins[] | select(.source | type == "object") | [.name, .source.url, .source.sha] | @tsv' "$catalog")

while IFS=$'\t' read -r name url old; do
  [[ -n $name ]] || continue
  new=$(git ls-remote "$url" HEAD | cut -f1)
  [[ $new =~ ^[0-9a-f]{40}$ ]] || { echo "No commit found for $name at $url" >&2; exit 1; }
  [[ $new != "$old" ]] || continue
  updated=$(jq --arg n "$name" --arg sha "$new" '(.plugins[] | select(.name == $n) | .source.sha) = $sha' "$catalog")
  printf '%s\n' "$updated" > "$catalog"
  echo "- $name: ${url%.git}/compare/$old...$new"
done <<< "$links"
