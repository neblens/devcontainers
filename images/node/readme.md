# Node.js image

[`base`](../base/readme.md) with Node.js 26 and pnpm from this repository's [`node-feature`](../../features/node-feature/readme.md).

The image metadata adds `${containerWorkspaceFolder}/node_modules/.bin` to `PATH`, so the repository's binaries run without `pnpm exec`.
When the container is created, `pnpm install` runs if the repository has a `package.json`.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/node:26"
}
```

| Tag, for example | Follows                  |
| :--------------- | :----------------------- |
| `26`             | The latest Node.js 26    |
| `26.14`          | The latest Node.js 26.14 |
| `26.14.0`        | Node.js 26.14.0          |
| `sha-<commit>`   | The build of a commit    |
| `latest`         | The latest build         |

## What is kept between rebuilds

| Folder                   | Stored in                            | Shared with             |
| :----------------------- | :----------------------------------- | :---------------------- |
| `~/.claude`              | volume `devcontainers-shared-claude` | all your dev containers |
| `~/.config/gh`           | volume `${devcontainerId}-gh-config` | nothing                 |
| `/mnt/pnpm`, `PNPM_HOME` | volume `devcontainers-shared-pnpm`   | all your dev containers |

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/node/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/node:latest
```

It starts from `ghcr.io/neblens/devcontainers/base:latest`, build [`base`](../base/readme.md#build) first to test a change to it.
