#!/usr/bin/env bash
# Builds every image for amd64 and arm64, pushes it under its commit, then tags it latest and with its language version.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"
sha="sha-${GITHUB_SHA::7}"

# base first: the other images start from base:latest.
for image in base $(ls images | grep -vx base); do
	ref="$registry/$image"
	devcontainer build --workspace-folder . \
		--config "images/$image/.devcontainer/devcontainer.json" \
		--image-name "$ref:$sha" \
		--platform linux/amd64,linux/arm64 \
		--push

	case "$image" in
	go)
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
