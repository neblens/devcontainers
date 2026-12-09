#!/usr/bin/env bash
# Usage: scripts/test-image.sh <image> <reference>, starts the image as a consuming repository would.

set -euo pipefail

image=$1
ref=$2

workspace=$(mktemp -d)
mkdir "$workspace/.devcontainer"
printf '{ "image": "%s" }\n' "$ref" >"$workspace/.devcontainer/devcontainer.json"
devcontainer up --workspace-folder "$workspace" >/dev/null

status=0
check() {
	local name=$1
	shift
	if devcontainer exec --workspace-folder "$workspace" "$@" >/dev/null 2>&1; then
		echo "ok   $image: $name"
	else
		echo "FAIL $image: $name"
		status=1
	fi
}

check "runs as code, UID 1000" sh -c '[ "$(id -un)" = code ] && [ "$(id -u)" = 1000 ]'
check "zsh is the login shell" sh -c 'getent passwd code | grep -q "zsh$"'
check "claude" claude --version
check "gh" gh --version
[ "$image" != go ] || check "go" go version
# Every language image ships node-feature.
[ "$image" = base ] || {
	check "node" node --version
	check "pnpm" pnpm --version
	check "PNPM_HOME" sh -c '[ "$PNPM_HOME" = /mnt/pnpm ]'
	check "remoteEnv adds node_modules/.bin" sh -c 'echo "$PATH" | grep -q node_modules/.bin'
}

docker ps -aq --filter "label=devcontainer.local_folder=$workspace" | xargs -r docker rm -f >/dev/null
exit $status
