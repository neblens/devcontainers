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
	local output
	if output=$(devcontainer exec --workspace-folder "$workspace" "$@" 2>&1); then
		echo "ok   $image: $name"
	else
		echo "FAIL $image: $name"
		echo "$output"
		status=1
	fi
}

# devcontainer up gives code the host user's UID on Linux, the image's own UID is read without it.
uid=$(docker run --rm "$ref" id -u code)
if [ "$uid" = 1000 ]; then
	echo "ok   $image: code has UID 1000 in the image"
else
	echo "FAIL $image: code has UID $uid in the image"
	status=1
fi
check "runs as code" sh -c '[ "$(id -un)" = code ]'
check "zsh is the login shell" sh -c 'getent passwd code | grep -q "zsh$"'
check "git aliases" grep -q "alias g=git" /home/code/.zshrc
check "claude" claude --version
check "gh" gh --version
case "$image" in go | go-* | neblens) check "go" go version ;; esac
# The daemon starts in the background with the container.
case "$image" in go-docker) check "docker" timeout 60 sh -c 'until docker info >/dev/null 2>&1; do sleep 1; done' ;; esac
case "$image" in go-astro-python) check "python" python --version ;; esac
# The desktop starts in the background with the container.
case "$image" in *-desktop | neblens) check "desktop" timeout 60 sh -c 'until curl -s -o /dev/null http://localhost:6080; do sleep 1; done' ;; esac
case "$image" in neblens)
	check "kourou" kourou help
	check "kouadm" kouadm help
	;;
esac
case "$image" in node | go-node* | go-astro* | neblens)
	check "node" node --version
	check "pnpm" pnpm --version
	check "remoteEnv adds node_modules/.bin" sh -c 'echo "$PATH" | grep -q node_modules/.bin'
	;;
esac

docker ps -aq --filter "label=devcontainer.local_folder=$workspace" | xargs -r docker rm -f >/dev/null
exit $status
