#!/usr/bin/env bash

set -e

SETTINGS=.claude/settings.json

# Workspace trust lives in ~/.claude.json, outside the volume, so a rebuild loses it.
CLAUDE_JSON="$HOME/.claude.json"
[ -s "$CLAUDE_JSON" ] || echo '{}' >"$CLAUDE_JSON"
jq --arg dir "$PWD" '.projects[$dir].hasTrustDialogAccepted = true' "$CLAUDE_JSON" >"$CLAUDE_JSON.tmp"
mv "$CLAUDE_JSON.tmp" "$CLAUDE_JSON"

# Local scope keeps the CLI from rewriting the committed and the shared settings.
jq -r '.extraKnownMarketplaces // {} | to_entries[] | .value.source
  | .repo // .url // .path // empty' "$SETTINGS" |
	while read -r source; do
		claude plugin marketplace add --scope local "$source"
	done
claude plugin marketplace update

installed=$(claude plugin list)
jq -r '.enabledPlugins // {} | to_entries[] | select(.value) | .key' "$SETTINGS" |
	while read -r plugin; do
		grep -qF "$plugin" <<<"$installed" || claude plugin install --scope local "$plugin"
	done

cat >> "$HOME/.zshrc" <<'EOF2'
alias g="git"
alias a="git add -p"
alias s="git status"
alias d="git diff"
EOF2
