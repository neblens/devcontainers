#!/usr/bin/env bash
# Fails a pull request that changes an image without raising the version in its manifest.json.

set -euo pipefail

git fetch --quiet --depth=1 origin "$GITHUB_BASE_REF"

status=0
for image in $(gh pr diff "$PR_NUMBER" --name-only | sed -n 's|^images/\([^/]*\)/.*|\1|p' | sort -u); do
	manifest="images/$image/manifest.json"
	[ -d "images/$image" ] || continue
	# A new image has no previous version.
	previous=$(git show "FETCH_HEAD:$manifest" 2>/dev/null | jq -r .version) || continue
	current=$(jq -r .version "$manifest")
	if [ "$current" = "$previous" ] || [ "$(printf '%s\n' "$previous" "$current" | sort -V | tail -1)" != "$current" ]; then
		echo "::error file=$manifest::$image changed, raise its version above $previous."
		status=1
	fi
done
exit $status
