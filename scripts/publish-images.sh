#!/usr/bin/env bash
# Builds every image for the runner's architecture and pushes it as sha-<commit>-<arch>, merge-images.sh then joins the architectures.
# Reuses the layers of the published image, unless NO_CACHE is true.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"
sha="sha-${GITHUB_SHA::7}"
arch=$(docker version -f '{{.Server.Arch}}')

# Tagged locally as the published image, so the images that extend it find it: base first, then ls order, go before go-astro.
for image in base $(ls images | grep -vx base); do
	ref="$registry/$image"
	cache=(--cache-from "type=registry,ref=$ref:latest")
	[ "${NO_CACHE:-}" != true ] || cache=(--no-cache)

	devcontainer build --workspace-folder . \
		--config "images/$image/.devcontainer/devcontainer.json" \
		--image-name "$ref:latest" \
		"${cache[@]}"

	docker tag "$ref:latest" "$ref:$sha-$arch"
	docker push "$ref:$sha-$arch"
done
