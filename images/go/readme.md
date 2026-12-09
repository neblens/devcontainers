# Go image

[`base`](../base/readme.md) with Go 1.27, from the official `go` feature.
A project with an Astro site uses [`go-astro`](../go-astro/readme.md) instead.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go:1.27"
}
```

| Tag, for example | Follows               |
| :--------------- | :-------------------- |
| `1.27`           | The latest Go 1.27    |
| `1.27.5`         | Go 1.27.5             |
| `sha-<commit>`   | The build of a commit |
| `latest`         | The latest build      |

## What is kept between rebuilds

| Folder         | Stored in                            | Shared with             |
| :------------- | :----------------------------------- | :---------------------- |
| `~/.claude`    | volume `devcontainers-shared-claude` | all your dev containers |
| `~/.config/gh` | volume `${devcontainerId}-gh-config` | nothing                 |

The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go:latest
```

It starts from `ghcr.io/neblens/devcontainers/base:latest`, build [`base`](../base/readme.md#build) first to test a change to it.
