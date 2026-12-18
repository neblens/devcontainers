#!/bin/sh

set -e

RELEASES=https://github.com/neblens/kourou/releases

# Every Kourou release is a pre-release so far, which /releases/latest skips.
if [ "$VERSION" = latest ]; then
	VERSION=$(curl -fsSL "https://api.github.com/repos/neblens/kourou/releases?per_page=1" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n 1)
	[ -n "$VERSION" ] || {
		echo "kourou-feature could not find the latest Kourou release" >&2
		exit 1
	}
fi

ARCH=$(dpkg --print-architecture)
DOWNLOAD_PATH=$(mktemp -d)
cd "$DOWNLOAD_PATH"

curl -fsSLO "$RELEASES/download/$VERSION/SHA256SUMS"
for cli in kourou kouadm; do
	archive="${cli}_${VERSION}_linux_${ARCH}.tar.gz"
	curl -fsSLO "$RELEASES/download/$VERSION/$archive"
	grep " $archive\$" SHA256SUMS | sha256sum -c -
	tar -xzf "$archive" --no-same-owner -C /usr/local/bin "$cli"
done

cd /
rm -rf "$DOWNLOAD_PATH"

kourou help >/dev/null
kouadm help >/dev/null

# The volumes mount into ~/.config, which must belong to the user, and the profiles hold keys.
CONFIG_PATH="/home/${_REMOTE_USER}/.config"

mkdir -p "$CONFIG_PATH/kourou" "$CONFIG_PATH/kouadm"
chmod 700 "$CONFIG_PATH/kourou" "$CONFIG_PATH/kouadm"

chown -R $_REMOTE_USER:$_REMOTE_USER "$CONFIG_PATH"
