# Neblens dev containers

[Dev Container](https://containers.dev) features and images used across Neblens repositories.

> [!WARNING]
> These dev containers are built for Neblens' internal repositories.
> They assume our accounts, tools and conventions, and change without notice.
> They are not meant for use outside Neblens and come with no support.

## Layout

| Folder                             | Holds                                                       |
| :--------------------------------- | :---------------------------------------------------------- |
| [`features/`](features/)           | Features installed into a container, one folder per feature |
| [`images/`](images/)               | Ready-to-use images, one folder per image                   |
| [`.devcontainer/`](.devcontainer/) | The container used to work on this repository               |

## Features

| Feature                                                         | Installs                                                                             |
| :-------------------------------------------------------------- | :----------------------------------------------------------------------------------- |
| [`claude-code-feature`](features/claude-code-feature/readme.md) | Claude Code, with its config kept across rebuilds                                    |
| [`gh-feature`](features/gh-feature/readme.md)                   | The GitHub CLI, with its login kept across rebuilds                                  |
| [`node-feature`](features/node-feature/readme.md)               | Node.js 26 and pnpm, with the official `node` feature                                |
| [`astro-feature`](features/astro-feature/readme.md)             | The Astro and Biome VS Code extensions, with `node-feature` and `playwright-feature` |
| [`playwright-feature`](features/playwright-feature/readme.md)   | Playwright's system libraries, Chromium on start                                     |

## Images

| Image                                                 | Adds                                                                                       |
| :---------------------------------------------------- | :----------------------------------------------------------------------------------------- |
| [`base`](images/base/readme.md)                       | Debian trixie slim, the `code` user, zsh, `remoteEnv`, `claude-code-feature`, `gh-feature` |
| [`go`](images/go/.devcontainer/devcontainer.json)     | `base`, Go 1.27, `astro-feature`                                                           |
| [`node`](images/node/.devcontainer/devcontainer.json) | `base`, `node-feature`                                                                     |

A repository uses one in its `.devcontainer/devcontainer.json`:

```json
{
	"image": "ghcr.io/neblens/devcontainers/node:26"
}
```

The user, `remoteEnv`, volumes and extensions come with the image.
In a project's first container, log in to GitHub once, see [`gh-feature`](features/gh-feature/readme.md#logging-in).

### With Docker Compose

Compose prefixes every volume with its project name, so the volumes stop being shared between projects.
A Compose-based repository declares them with a fixed name in its compose file:

```yaml
volumes:
  devcontainers-shared-claude:
    name: devcontainers-shared-claude
  devcontainers-shared-pnpm:
    name: devcontainers-shared-pnpm
  devcontainers-shared-playwright:
    name: devcontainers-shared-playwright
```

## Publishing

[`publish.yml`](.github/workflows/publish.yml) runs on every push to `main` that touches `features/` or `images/`, or by hand.

- Features are published to `ghcr.io/neblens/devcontainers/<id>`, under the `version` of their `devcontainer-feature.json`.
- Images are built for `linux/amd64` and `linux/arm64`, then tagged `latest`, `sha-<commit>` and the language version they ship:

  | Image  | Tags, for example        |
  | :----- | :----------------------- |
  | `go`   | `1.27.5`, `1.27`         |
  | `node` | `26.14.0`, `26.14`, `26` |

- Packages are public.
  GHCR creates a package as private, so each new package is made public once by hand: package settings, "Change visibility".
  The `visibility` job fails, with a link to the settings, until every package is public.
- Images install the features of the same commit, not the published ones.

## Working on this repository

1. Open the repository in VS Code and run "Dev Containers: Reopen in Container".
2. Set `CONTEXT7_API_KEY` in the host environment VS Code starts from, for the context7 MCP server.
3. Run `pnpm install`, which sets up the pre-commit hook that checks staged files with Biome, `pnpm check:fix` applies the safe fixes.

A change to a feature is tested by rebuilding the container, "Dev Containers: Rebuild Container".

On every pull request, [`test.yml`](.github/workflows/test.yml) runs `pnpm check`, validates the features, builds the images and runs [`scripts/test-image.sh`](scripts/test-image.sh) on each.

## License

[MIT](LICENSE.md).
