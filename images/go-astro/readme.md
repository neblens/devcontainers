# Go and Astro image

[`go`](../go/readme.md) with this repository's [`astro-feature`](../../features/astro-feature/readme.md), for a Go project with an Astro or Starlight site.

`astro-feature` brings:

- Node.js 26 and pnpm, from [`node-feature`](../../features/node-feature/readme.md);
- Playwright's system libraries and Chromium, from [`playwright-feature`](../../features/playwright-feature/readme.md);
- the Astro and Biome VS Code extensions.

The image metadata adds `${containerWorkspaceFolder}/node_modules/.bin` to `PATH`, so the site's binaries run without `pnpm exec`.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go-astro:1-1.27"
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
| `/mnt/pnpm`, `PNPM_HOME` | volume `devcontainers-shared-pnpm`       | all your dev containers |
| `~/.cache/ms-playwright` | volume `devcontainers-shared-playwright` | all your dev containers |

The Go module and build caches are not kept, a rebuild downloads the modules again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go-astro/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go-astro:latest
```

It starts from `ghcr.io/neblens/devcontainers/go:1`, build [`go`](../go/readme.md#build) first to test a change to it.
