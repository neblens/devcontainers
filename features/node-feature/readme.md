# Node.js and pnpm

Extends the official [`node` feature](https://github.com/devcontainers/features/tree/main/src/node), which installs Node.js 26 and pnpm.
When the container is created, runs `pnpm install` if the repository has a `package.json`.

The Node.js version is set in `dependsOn`, a feature cannot pass its own options to it.

## What is kept between rebuilds

Nothing: the package store and global binaries live in the container and are lost on rebuild.

pnpm only hardlinks packages from a store on the same file system as `node_modules`, the default store sits on another one than the bind-mounted repository, so pnpm copies them.
A repository sets `storeDir: node_modules/.pnpm-store` in `pnpm-workspace.yaml` to get hardlinks, as this one does.
