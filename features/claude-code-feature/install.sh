#!/bin/sh

set -e

install -D -m 755 post-create.sh /usr/local/share/claude-code-feature/post-create.sh

CLAUDE_PATH="/home/${_REMOTE_USER}/.claude"

# Created before the volume mounts, so it lands with the user's ownership.
mkdir -p "$CLAUDE_PATH/projects" "$CLAUDE_PATH/plugins"

chown -R $_REMOTE_USER:$_REMOTE_USER "$CLAUDE_PATH"

su - "$_REMOTE_USER" <<'EOL'
cd /tmp
curl -fsSL https://claude.ai/install.sh -o claude-install.sh
chmod +x claude-install.sh
./claude-install.sh
rm -f claude-install.sh
EOL
