#!/bin/sh

set -e

CLAUDE_PATH="/home/${_CONTAINER_USER}/.claude"

# Created before the volume mounts, so it lands with the user's ownership.
mkdir -p "$CLAUDE_PATH/projects" "$CLAUDE_PATH/plugins"

chown -R $_CONTAINER_USER:$_CONTAINER_USER "$CLAUDE_PATH"

su - "$_CONTAINER_USER" <<'EOL'
cd /tmp
curl -fsSL https://claude.ai/install.sh -o claude-install.sh
chmod +x claude-install.sh
./claude-install.sh
rm -f claude-install.sh
EOL
