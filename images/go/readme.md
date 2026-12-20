# Go image

[`base`](../base/readme.md) with Go 1.27, from the official `go` feature.
A project with an Astro site uses [`go-astro`](../go-astro/readme.md) instead.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go:1-1.27"
}
```

| Tag, for example | Follows                                    |
| :--------------- | :----------------------------------------- |
| `1-1.27`         | Image 1, the latest Go 1.27                |
| `1.2.3-1.27.5`   | Image 1.2.3, Go 1.27.5                     |
| `1`, `1.2.3`     | The image version, whatever Go it ships    |
| `1.27`, `1.27.5` | The Go version, whatever the image version |
| `sha-<commit>`   | The build of a commit                      |
| `latest`         | The latest build                           |

The image version is in [`manifest.json`](manifest.json), its major changes on a breaking change.

## What is kept between rebuilds

| Folder         | Stored in                            | Shared with             |
| :------------- | :----------------------------------- | :---------------------- |
| `~/.claude`    | volume `devcontainers-shared-claude` | all your dev containers |
| `~/.codex`     | volume `devcontainers-shared-codex`  | all your dev containers |
| `~/.config/gh` | volume `${devcontainerId}-gh-config` | nothing                 |

The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go:latest
```

It starts from `ghcr.io/neblens/devcontainers/base:1`, build [`base`](../base/readme.md#build) first to test a change to it.
