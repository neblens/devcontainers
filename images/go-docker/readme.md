# Go and Docker image

[`go`](../go/readme.md) with Docker in Docker, from the official `docker-in-docker` feature, for a Go project whose tests start containers.

The container runs its own Docker daemon, apart from the host's: `docker`, `docker compose` and `docker buildx` work as `code`.

> [!WARNING]
> The daemon needs a privileged container, the feature sets it.
> A privileged container reaches the host kernel and devices, Claude Code in it is no longer kept from the host.
> Use this image only for a repository that needs Docker.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go-docker:1-1.27"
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

| Folder                | Stored in                                          | Shared with             |
| :-------------------- | :------------------------------------------------- | :---------------------- |
| `~/.claude`           | volume `devcontainers-shared-claude`               | all your dev containers |
| `~/.codex`            | volume `devcontainers-shared-codex`                | all your dev containers |
| `~/.config/gh`        | volume `${devcontainerId}-gh-config`               | nothing                 |
| `/var/lib/docker`     | volume `dind-var-lib-docker-${devcontainerId}`     | nothing                 |
| `/var/lib/containerd` | volume `dind-var-lib-containerd-${devcontainerId}` | nothing                 |

The Docker images and containers survive a rebuild, removing the dev container leaves the `dind-*` volumes behind, `docker volume rm` reclaims them.
The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go-docker/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go-docker:latest
```

It starts from `ghcr.io/neblens/devcontainers/go:1`, build [`go`](../go/readme.md#build) first to test a change to it.
