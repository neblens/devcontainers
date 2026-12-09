---

paths:

- "features/**/*"
- "images/**/*"

---

# Features and images

## Features

- A feature's folder name matches the `id` in its `devcontainer-feature.json`.
- Each feature has `devcontainer-feature.json`, `install.sh` and `readme.md`.
- A feature id ends with `-feature`, so it never matches an image name in `ghcr.io/<owner>/devcontainers`.
- `devcontainer-feature.json` is plain JSON, comments go in the `readme.md`.
- A feature's `post-create.sh` is copied to `/usr/local/share/<id>/` by `install.sh` and named in `postCreateCommand`.
- `installsAfter` lists `ghcr.io/devcontainers/features/common-utils:1`.
- `dependsOn` names this repo's features as `../../../features/<id>`, resolved from the image's `devcontainer.json` folder, so the feature only works in an image.
- Bump `version` in `devcontainer-feature.json` on every change, the published tags follow it.

## install.sh

- Runs as root at build time, starts with `set -e`.
- Cannot read the feature's `containerEnv`, written after every install layer: a value it needs is repeated, with a comment.
- The remote user comes from `$_CONTAINER_USER`, never hardcoded.
- Creates and `chown`s every mount target, so the volume lands with the user's ownership.
- Runs user-level installs with `su - "$_CONTAINER_USER"`.

## Volumes

- A shared volume is named `devcontainers-shared-<name>`, a per-project one `${devcontainerId}-<name>`.
- A new shared volume is added to the compose snippet in `README.md`, Compose prefixes it otherwise.
- The feature's `readme.md` states what is kept between rebuilds and where.

## Images

- An image is a `devcontainer.json` without a dockerfile.
- What every container shares, user, `remoteEnv`, settings, goes in `images/base`.
- Other images start from `ghcr.io/neblens/devcontainers/base:latest`.
- An image references this repo's features as `../../../features/<id>`, so it ships the features of its own commit.
- A new image gets a `case` in `scripts/publish-images.sh`, reading its language version from the built image, and one in `scripts/test-image.sh`.
