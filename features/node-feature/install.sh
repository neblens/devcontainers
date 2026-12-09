#!/bin/sh

set -e

install -D -m 755 post-create.sh /usr/local/share/node-feature/post-create.sh

# containerEnv is unset during install, keep in sync with devcontainer-feature.json.
PNPM_HOME="/mnt/pnpm"

mkdir -p "$PNPM_HOME/bin" && chown -R $_CONTAINER_USER:$_CONTAINER_USER "$PNPM_HOME"
