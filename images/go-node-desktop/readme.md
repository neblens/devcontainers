# Go, Node.js and desktop image

[`go-node`](../go-node/readme.md) with a lightweight desktop, from the official `desktop-lite` feature, for a Go project with a Node.js part that needs a visible browser, such as headed Playwright runs.
It adds Playwright's system libraries and Chromium, from [`playwright-feature`](../../features/playwright-feature/readme.md).

`desktop-lite` installs the Fluxbox desktop, a TigerVNC server on port `5901` and its noVNC web client on port `6080`.
Port `6080` is not forwarded automatically: forward it from the Ports view, open it, click **Connect** and enter the password, `vscode`.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go-node-desktop:1-1.27"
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
| `~/.codex`               | volume `devcontainers-shared-codex`      | all your dev containers |
| `~/.config/gh`           | volume `${devcontainerId}-gh-config`     | nothing                 |
| `~/.cache/ms-playwright` | volume `devcontainers-shared-playwright` | all your dev containers |

The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go-node-desktop/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go-node-desktop:latest
```

It starts from `ghcr.io/neblens/devcontainers/go-node:1`, build [`go-node`](../go-node/readme.md#build) first to test a change to it.
