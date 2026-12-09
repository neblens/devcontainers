#!/usr/bin/env bash
# Fails on every package that is not public, with a link to its settings: no API can make a package public.

set -euo pipefail

owner="${GITHUB_REPOSITORY_OWNER,,}"
repo="${GITHUB_REPOSITORY#*/}"
repo="${repo,,}"
scope=orgs
[ "$OWNER_TYPE" = User ] && scope=users

status=0
for id in $(ls features) $(ls images); do
	name="$repo%2F$id"
	visibility=$(gh api "/$scope/$owner/packages/container/$name" --jq .visibility) || visibility=unreadable
	if [ "$visibility" != public ]; then
		echo "::error::$repo/$id is $visibility, make it public: https://github.com/$scope/$owner/packages/container/$name/settings"
		status=1
	fi
done
exit $status
