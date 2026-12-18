#!/usr/bin/env bash

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"

# Tagged as the published latest and major, so the images that extend it build on this one.
# go-node goes before go-astro, which extends it, ls sorts go-node-desktop before neblens.
for image in base go go-node $(ls images | grep -vxE "base|go|go-node"); do
	devcontainer build --workspace-folder . \
		--config "images/$image/.devcontainer/devcontainer.json" \
		--image-name "$registry/$image:latest" \
		--cache-from "type=registry,ref=$registry/$image:latest"
	version=$(jq -r .version "images/$image/manifest.json")
	docker tag "$registry/$image:latest" "$registry/$image:${version%%.*}"
	scripts/test-image.sh "$image" "$registry/$image:latest"
done
