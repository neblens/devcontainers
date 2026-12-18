#!/usr/bin/env bash
# merge-images.sh joins the architectures.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"
sha="sha-${GITHUB_SHA::7}"
arch=$(docker version -f '{{.Server.Arch}}')

# Tagged locally as the published latest and major, so the images that extend it find it.
# go-node goes before go-astro, which extends it, ls sorts go-node-desktop before neblens.
for image in base go go-node $(ls images | grep -vxE "base|go|go-node"); do
	ref="$registry/$image"
	cache=(--cache-from "type=registry,ref=$ref:latest")
	[ "${NO_CACHE:-}" != true ] || cache=(--no-cache)

	devcontainer build --workspace-folder . \
		--config "images/$image/.devcontainer/devcontainer.json" \
		--image-name "$ref:latest" \
		"${cache[@]}"

	version=$(jq -r .version "images/$image/manifest.json")
	docker tag "$ref:latest" "$ref:${version%%.*}"
	docker tag "$ref:latest" "$ref:$sha-$arch"
	docker push "$ref:$sha-$arch"
done
