#!/usr/bin/env bash
# Joins the amd64 and arm64 builds of every image under its commit, then tags it latest, with its version, its language version and both combined.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"
sha="sha-${GITHUB_SHA::7}"

for image in base $(ls images | grep -vx base); do
	ref="$registry/$image"
	docker buildx imagetools create --tag "$ref:$sha" "$ref:$sha-amd64" "$ref:$sha-arm64"

	version=$(jq -r .version "images/$image/manifest.json")
	versions="$version ${version%.*} ${version%%.*}"

	case "$image" in
	go | go-astro | go-docker)
		language=$(docker run --rm "$ref:$sha" go env GOVERSION)
		language=${language#go}
		languages="$language ${language%.*}"
		;;
	node)
		language=$(docker run --rm "$ref:$sha" node --version)
		language=${language#v}
		languages="$language ${language%.*} ${language%%.*}"
		;;
	*) languages="" ;;
	esac

	tags="latest $versions $languages"
	for v in $versions; do
		for l in $languages; do tags+=" $v-$l"; done
	done
	# Go versions look like image versions, go:1.27 would be both.
	duplicates=$(tr ' ' '\n' <<<"$tags" | sort | uniq -d)
	if [ -n "$duplicates" ]; then
		echo "::error::$image has a version equal to its language version: $duplicates"
		exit 1
	fi

	args=()
	for tag in $tags; do args+=(--tag "$ref:$tag"); done
	docker buildx imagetools create "${args[@]}" "$ref:$sha"
done
