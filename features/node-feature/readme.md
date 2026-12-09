# Node.js and pnpm

Extends the official [`node` feature](https://github.com/devcontainers/features/tree/main/src/node), which installs Node.js 26 and pnpm.
When the container is created, runs `pnpm install` if the repository has a `package.json`.

The Node.js version is set in `dependsOn`, a feature cannot pass its own options to it.

## What is kept between rebuilds

| Folder                   | Stored in                          | Shared with             |
| :----------------------- | :--------------------------------- | :---------------------- |
| `/mnt/pnpm`, `PNPM_HOME` | volume `devcontainers-shared-pnpm` | all your dev containers |

`PNPM_HOME` holds the global binaries and, unless the repository sets `storeDir`, the package store.
The store sits on another file system than the bind-mounted repository, so pnpm copies packages instead of hardlinking them.
A repository that wants hardlinks sets `storeDir: node_modules/.pnpm-store` in `pnpm-workspace.yaml`, as this one does.

With Docker Compose, the shared volume is only shared if the compose file names it, see [the README](../../README.md#with-docker-compose).
