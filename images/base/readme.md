# Base image

Debian trixie slim with the `code` user, UID 1000, zsh and the common tools from `common-utils`, plus Claude Code, Codex and the GitHub CLI from this repository's `claude-code-feature`, `codex-feature` and `gh-feature`.

The image metadata also carries:

- `remoteUser: code`;
- a `postCreateCommand` that adds the git aliases `g`, `a` (`git add -p`), `s` (`git status`) and `d` (`git diff`) to `~/.zshrc`;
- the `remoteEnv` that re-asserts `PATH`, forwards `CONTEXT7_API_KEY` and drops the host sockets and credential helpers;
- the VS Code settings that keep host git and Docker credentials out.

What each one keeps out, and what still gets through, is in [Security](../../README.md#security).

A container built on it gets all of that without repeating it in its `devcontainer.json`.
Languages come from features: `ghcr.io/devcontainers/features/go`, or this repository's `node-feature`.

## Version

Tagged `1`, `1.2`, `1.2.3` from the `version` in [`manifest.json`](manifest.json), plus `latest` and `sha-<commit>`.
The other images start from `base:<major>`, a new major reaches them only when they move to it.

## Build

[`publish.yml`](../../.github/workflows/publish.yml) builds it with the [Dev Container CLI](https://github.com/devcontainers/cli), which runs the features and writes the metadata label.
A local build, from the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/base/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/base:latest
```
