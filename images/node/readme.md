# Node.js image

[`base`](../base/readme.md) with Node.js 26 and pnpm from this repository's [`node-feature`](../../features/node-feature/readme.md).

The image metadata adds `${containerWorkspaceFolder}/node_modules/.bin` to `PATH`, so the repository's binaries run without `pnpm exec`.
When the container is created, `pnpm install` runs if the repository has a `package.json`.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/node:1-26"
}
```

| Tag, for example         | Follows                                         |
| :----------------------- | :---------------------------------------------- |
| `1-26`                   | Image 1, the latest Node.js 26                  |
| `1.2-26.14`              | Image 1.2, the latest Node.js 26.14             |
| `1.2.3-26.14.0`          | Image 1.2.3, Node.js 26.14.0                    |
| `1`, `1.2`, `1.2.3`      | The image version, whatever Node.js it ships    |
| `26`, `26.14`, `26.14.0` | The Node.js version, whatever the image version |
| `sha-<commit>`           | The build of a commit                           |
| `latest`                 | The latest build                                |

The image version is in [`manifest.json`](manifest.json), its major changes on a breaking change.

## What is kept between rebuilds

| Folder                   | Stored in                            | Shared with             |
| :----------------------- | :----------------------------------- | :---------------------- |
| `~/.claude`              | volume `devcontainers-shared-claude` | all your dev containers |
| `~/.codex`               | volume `devcontainers-shared-codex`  | all your dev containers |
| `~/.config/gh`           | volume `${devcontainerId}-gh-config` | nothing                 |
| `/mnt/pnpm`, `PNPM_HOME` | volume `devcontainers-shared-pnpm`   | all your dev containers |

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/node/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/node:latest
```

It starts from `ghcr.io/neblens/devcontainers/base:1`, build [`base`](../base/readme.md#build) first to test a change to it.
