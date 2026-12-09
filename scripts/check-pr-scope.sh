#!/usr/bin/env bash
# Fails a pull request that changes both features and images: the images install the published features, not the pull request's.

set -euo pipefail

files=$(gh pr diff "$PR_NUMBER" --name-only)
if grep -q '^features/' <<<"$files" && grep -q '^images/' <<<"$files"; then
	echo "::error::Split this pull request: publish the features first, then change the images."
	exit 1
fi
