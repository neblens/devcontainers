# Claude Code in the dev container

Installs the [Claude Code](https://claude.ai/code) command line tool, with the official install script, and its VS Code extension.

## What is kept between rebuilds

| Folder      | Stored in                            | Shared with             |
| :---------- | :----------------------------------- | :---------------------- |
| `~/.claude` | volume `devcontainers-shared-claude` | all your dev containers |

Your login, user settings, history and plugins follow you from one dev container to another.
Each project still turns on only the plugins its `.claude/settings.json` enables. `~/.claude.json`, which holds MCP server approvals and workspace trust, is not kept. [`post-create.sh`](post-create.sh) marks the workspace as trusted on each create, so Claude Code skips the trust dialog and applies the project settings straight away.

## Plugins

Plugins are declared in the project's [`.claude/settings.json`](../../.claude/settings.json):

- `extraKnownMarketplaces` says where each plugin comes from;
- `enabledPlugins` turns each one on.

Declaring a plugin doesn't download it. When the container is created, [`post-create.sh`](post-create.sh) adds every marketplace listed and installs every enabled plugin, a project without `.claude/settings.json` is skipped. To add a plugin, edit `settings.json` and rebuild the container.

The script installs at _local_ scope, which writes only to `.claude/settings.local.json` (git-ignored). That keeps plugins out of the shared `~/.claude/settings.json` and stops the tool from rewriting the committed project settings.

With Docker Compose, the volume is only shared if the compose file names it, see [the README](../../README.md#with-docker-compose).
