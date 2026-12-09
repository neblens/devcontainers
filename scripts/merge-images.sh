#!/usr/bin/env bash
# Joins the amd64 and arm64 builds of every image under its commit, then tags it latest and with its language version.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"
sha="sha-${GITHUB_SHA::7}"

for image in base $(ls images | grep -vx base); do
	ref="$registry/$image"
	docker buildx imagetools create --tag "$ref:$sha" "$ref:$sha-amd64" "$ref:$sha-arm64"

	case "$image" in
	go | go-astro)
		version=$(docker run --rm "$ref:$sha" go env GOVERSION)
		version=${version#go}
		tags="$version ${version%.*}"
		;;
	node)
		version=$(docker run --rm "$ref:$sha" node --version)
		version=${version#v}
		tags="$version ${version%.*} ${version%%.*}"
		;;
	*) tags="" ;;
	esac

	args=()
	for tag in latest $tags; do args+=(--tag "$ref:$tag"); done
	docker buildx imagetools create "${args[@]}" "$ref:$sha"
done
