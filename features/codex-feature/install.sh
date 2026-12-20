#!/bin/sh

set -e

CODEX_PATH="/home/${_REMOTE_USER}/.codex"

# Created before the volume mounts, so it lands with the user's ownership.
mkdir -p "$CODEX_PATH"
chown -R $_REMOTE_USER:$_REMOTE_USER "$CODEX_PATH"

# The installer keeps the binary under CODEX_HOME, which the volume would hide: install it outside.
curl -fsSL https://chatgpt.com/codex/install.sh |
	CODEX_HOME=/usr/local/share/codex-feature CODEX_INSTALL_DIR=/usr/local/bin CODEX_NON_INTERACTIVE=1 sh
