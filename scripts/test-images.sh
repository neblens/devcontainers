#!/usr/bin/env bash
# Builds every image for the local platform, without pushing, and tests it.

set -euo pipefail

registry="ghcr.io/${GITHUB_REPOSITORY,,}"

# Tagged as the published image, so the images that extend it build on this one: base first, then ls order, go before go-astro.
for image in base $(ls images | grep -vx base); do
	devcontainer build --workspace-folder . \
		--config "images/$image/.devcontainer/devcontainer.json" \
		--image-name "$registry/$image:latest" \
		--cache-from "type=registry,ref=$registry/$image:latest"
	scripts/test-image.sh "$image" "$registry/$image:latest"
done
