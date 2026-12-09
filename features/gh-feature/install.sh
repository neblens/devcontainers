#!/bin/sh

set -e

# System config, so ~/.gitconfig stays absent until the Dev Containers extension copies the host's.
for host in github.com gist.github.com; do
	git config --system --replace-all "credential.https://$host.helper" ''
	git config --system --add "credential.https://$host.helper" '!gh auth git-credential'
done

GH_CONFIG_PATH="/home/${_REMOTE_USER}/.config/gh"

mkdir -p "$GH_CONFIG_PATH"

chown -R $_REMOTE_USER:$_REMOTE_USER "$GH_CONFIG_PATH"
