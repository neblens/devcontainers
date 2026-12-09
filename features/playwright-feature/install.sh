#!/bin/sh

set -e

install -D -m 755 post-start.sh /usr/local/share/playwright-feature/post-start.sh

# The volume mounts into ~/.cache, which must belong to the user.
CACHE_PATH="/home/${_CONTAINER_USER}/.cache"

mkdir -p "$CACHE_PATH/ms-playwright"

chown -R $_CONTAINER_USER:$_CONTAINER_USER "$CACHE_PATH"
