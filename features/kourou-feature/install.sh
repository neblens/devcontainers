#!/bin/sh

set -e

if ! command -v go >/dev/null; then
	echo "kourou-feature needs Go, install the go feature or use an image that has it" >&2
	exit 1
fi

# A throwaway module and build cache, so they stay out of the image layer.
GO_TMP="$(mktemp -d)"
export GOPATH="$GO_TMP/gopath" GOCACHE="$GO_TMP/cache" GOFLAGS=-modcacherw GOBIN=/usr/local/bin

go install "github.com/neblens/kourou/cli/kouadm@${VERSION}"
go install "github.com/neblens/kourou/cli/kourou@${VERSION}"

rm -rf "$GO_TMP"

kouadm help >/dev/null
kourou help >/dev/null

# The volumes mount into ~/.config, which must belong to the user, and the profiles hold keys.
CONFIG_PATH="/home/${_REMOTE_USER}/.config"

mkdir -p "$CONFIG_PATH/kourou" "$CONFIG_PATH/kouadm"
chmod 700 "$CONFIG_PATH/kourou" "$CONFIG_PATH/kouadm"

chown -R $_REMOTE_USER:$_REMOTE_USER "$CONFIG_PATH"
