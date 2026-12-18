# Neblens image

[`go-node-desktop`](../go-node-desktop/readme.md) with this repository's [`kourou-feature`](../../features/kourou-feature/readme.md), for a Neblens project that talks to a Kourou install.

`go-node-desktop` brings Go, Node.js 26 and pnpm, Playwright's system libraries and Chromium, and a lightweight desktop on port `6080`.
`kourou-feature` brings the `kourou` and `kouadm` CLIs, from the latest Kourou release when the image is built.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/neblens:1-1.27"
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

| Folder                   | Stored in                                | Shared with             |
| :----------------------- | :--------------------------------------- | :---------------------- |
| `~/.claude`              | volume `devcontainers-shared-claude`     | all your dev containers |
| `~/.config/gh`           | volume `${devcontainerId}-gh-config`     | nothing                 |
| `~/.cache/ms-playwright` | volume `devcontainers-shared-playwright` | all your dev containers |
| `~/.config/kourou`       | volume `${devcontainerId}-kourou-config` | nothing                 |
| `~/.config/kouadm`       | volume `${devcontainerId}-kouadm-config` | nothing                 |

The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/neblens/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/neblens:latest
```

It starts from `ghcr.io/neblens/devcontainers/go-node-desktop:1`, build [`go-node-desktop`](../go-node-desktop/readme.md#build) first to test a change to it.
