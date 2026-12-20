# Codex in the dev container

Installs the [Codex](https://developers.openai.com/codex) command line tool, with the official install script, and its VS Code extension.

## What is kept between rebuilds

| Folder     | Stored in                           | Shared with             |
| :--------- | :---------------------------------- | :---------------------- |
| `~/.codex` | volume `devcontainers-shared-codex` | all your dev containers |

Your login, `config.toml`, trusted projects, history and plugins follow you from one dev container to another.

The binary lives outside the volume, in `/usr/local/share/codex-feature`, linked from `/usr/local/bin/codex`: a rebuild updates it to the latest release.

With Docker Compose, the volume is only shared if the compose file names it, see [the README](../../README.md#with-docker-compose).
