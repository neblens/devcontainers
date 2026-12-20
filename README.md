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
| [`codex-feature`](features/codex-feature/readme.md)             | Codex, with its config kept across rebuilds                                          |
| [`gh-feature`](features/gh-feature/readme.md)                   | The GitHub CLI, with its login kept across rebuilds                                  |
| [`kourou-feature`](features/kourou-feature/readme.md)           | The `kourou` and `kouadm` CLIs, with their profiles kept per project                 |
| [`node-feature`](features/node-feature/readme.md)               | Node.js 26 and pnpm, with the official `node` feature                                |
| [`astro-feature`](features/astro-feature/readme.md)             | The Astro and Biome VS Code extensions, with `node-feature` and `playwright-feature` |
| [`playwright-feature`](features/playwright-feature/readme.md)   | Playwright's system libraries, Chromium on start                                     |

## Images

| Image                                                   | Adds                                                                                       |
| :------------------------------------------------------ | :----------------------------------------------------------------------------------------- |
| [`base`](images/base/readme.md)                         | Debian trixie slim, the `code` user, zsh, `remoteEnv`, `claude-code-feature`, `gh-feature` |
| [`go`](images/go/readme.md)                             | `base`, Go 1.27                                                                            |
| [`go-astro`](images/go-astro/readme.md)                 | `go-node`, `astro-feature`                                                                 |
| [`go-astro-desktop`](images/go-astro-desktop/readme.md) | `go-astro`, a lightweight desktop                                                          |
| [`go-astro-python`](images/go-astro-python/readme.md)   | `go-astro`, Python 3.15                                                                    |
| [`go-docker`](images/go-docker/readme.md)               | `go`, Docker in Docker                                                                     |
| [`go-node`](images/go-node/readme.md)                   | `go`, `node-feature`                                                                       |
| [`go-node-desktop`](images/go-node-desktop/readme.md)   | `go-node`, `playwright-feature`, a lightweight desktop                                     |
| [`node`](images/node/readme.md)                         | `base`, `node-feature`                                                                     |

A repository uses one in its `.devcontainer/devcontainer.json`:

```json
{
	"image": "ghcr.io/neblens/devcontainers/node:1-26"
}
```

`1` is the image's major version, `26` the Node.js major: the container gets new Node.js 26 releases and image fixes, never a breaking image change.

The user, `remoteEnv`, volumes and extensions come with the image.
In a project's first container, log in to GitHub once, see [`gh-feature`](features/gh-feature/readme.md#logging-in).

### With Docker Compose

Compose prefixes every volume with its project name, so the volumes stop being shared between projects.
A Compose-based repository declares them with a fixed name in its compose file:

```yaml
volumes:
  devcontainers-shared-claude:
    name: devcontainers-shared-claude
  devcontainers-shared-codex:
    name: devcontainers-shared-codex
  devcontainers-shared-playwright:
    name: devcontainers-shared-playwright
```

## Security

Claude Code runs in these containers with broad permissions, so the container keeps the host's credentials out of its reach.
All of it lives in [`base`](images/base/.devcontainer/devcontainer.json), every image inherits it, a project repeats none of it.

### Host credentials

`base` unsets, in `remoteEnv`, the variables VS Code uses to hand host access to the container:

| Variable                                                       | Reaches                                           |
| :------------------------------------------------------------- | :------------------------------------------------ |
| `SSH_AUTH_SOCK`                                                | The host SSH agent and its keys                   |
| `GPG_AGENT_INFO`                                               | The host GPG agent, which signs commits           |
| `GIT_ASKPASS`, `VSCODE_GIT_ASKPASS_*`, `VSCODE_GIT_IPC_HANDLE` | The host git credentials, through VS Code         |
| `VSCODE_IPC_HOOK_CLI`, `BROWSER`                               | The VS Code window and the host browser           |
| `REMOTE_CONTAINERS_IPC`, `REMOTE_CONTAINERS_SOCKETS`           | The sockets the Dev Containers extension forwards |
| `REMOTE_CONTAINERS_DISPLAY_SOCK`, `WAYLAND_DISPLAY`            | The host display                                  |

`dev.containers.dockerCredentialHelper: false` in `base` completes it: the host Docker registry logins are not forwarded.

The host `~/.gitconfig` is copied, so commits carry your identity.
Its credential helpers cannot reach the host from the container, git authenticates with the `gh` token.

A project's `remoteEnv` adds to the image's, variable by variable, so it never sets one of these back.

> [!WARNING]
> Unsetting a variable hides a socket, it does not remove it.
> The forwarded sockets still sit in `/tmp`, a process that looks for them can use them.
> `SSH_AUTH_SOCK=$(ls /tmp/vscode-ssh-auth-*.sock) ssh-add -l` lists the host's SSH keys.

### SSH keys

The Dev Containers extension forwards the host SSH agent whenever VS Code starts with one, the container cannot refuse it.
The keys are protected on the host, with one of:

- An agent that asks before each use: `ssh-add -c <key>`, which needs an `ssh-askpass` program, or an agent like 1Password or Secretive.
- A hardware key, created with `ssh-keygen -t ed25519-sk`: each use needs a touch.
- No agent at all: quit VS Code, then start it with `env -u SSH_AUTH_SOCK code`, nothing is forwarded.

`SSH_AUTH_SOCK=$(ls /tmp/vscode-ssh-auth-*.sock) ssh -T git@github.com`, run in the container, checks it: it prompts on the host, or finds no socket.

### GitHub

- Git pushes and pulls with the `gh` token, not the host's credentials.
- Each project logs in once, with its own token, kept in a volume no other project mounts, see [`gh-feature`](features/gh-feature/readme.md).

### Shared between projects

Every container reads and writes these volumes:

| Volume                            | Holds                                             |
| :-------------------------------- | :------------------------------------------------ |
| `devcontainers-shared-claude`     | The Claude Code login, settings, history, plugins |
| `devcontainers-shared-codex`      | The Codex login, config, history, plugins         |
| `devcontainers-shared-playwright` | The Playwright browsers                           |

- A compromised project reaches the Claude Code and Codex logins of every other one.
- `CONTEXT7_API_KEY` is forwarded from the host to every container.

## Publishing

[`publish.yml`](.github/workflows/publish.yml) runs on every push to `main` that touches `features/` or `images/`, every Monday, or by hand.

- Features are published to `ghcr.io/neblens/devcontainers/<id>`, under the `version` of their `devcontainer-feature.json`.
- Images are built natively on an amd64 and an arm64 runner, pushed as `sha-<commit>-<arch>`, then joined and tagged:
  - `latest` and `sha-<commit>`;
  - the image's `version`, from its `manifest.json`: `1.2.3`, `1.2`, `1`;
  - the language version it ships;
  - each image version joined to each language version: `1-26`, `1.2-26.14`, `1.2.3-26.14.0`, ...

  | Image              | Language tags, for example | Combined, for example    |
  | :----------------- | :------------------------- | :----------------------- |
  | `go`               | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-astro`         | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-astro-desktop` | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-astro-python`  | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-docker`        | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-node`          | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `go-node-desktop`  | `1.27.5`, `1.27`           | `1-1.27`, `1.2.3-1.27.5` |
  | `node`             | `26.14.0`, `26.14`, `26`   | `1-26`, `1.2.3-26.14.0`  |

- A pull request that changes an image raises its `version`, the `versions` job fails otherwise.
- `sha-<commit>` is the only tag that never moves: the Monday build pushes upstream updates under the same version.
- Image builds reuse the layers of the published `latest`, the Monday run builds without cache so upstream updates land.
- Packages are public.
  GHCR creates a package as private, so each new package is made public once by hand: package settings, "Change visibility".
  The `visibility` job fails, with a link to the settings, until every package is public.
- Images install the features of the same commit, not the published ones.

## Working on this repository

1. Open the repository in VS Code and run "Dev Containers: Reopen in Container".
2. Set `CONTEXT7_API_KEY` in the host environment VS Code starts from, for the context7 MCP server.
3. Run `pnpm install`, which sets up the pre-commit hook that checks staged files with Biome, `pnpm check:fix` applies the safe fixes.

A change to a feature is tested by rebuilding the container, "Dev Containers: Rebuild Container".

On every pull request, [`test.yml`](.github/workflows/test.yml) runs `pnpm check`, checks that changed images raise their version, validates the features, builds the images on amd64 and arm64 and runs [`scripts/test-image.sh`](scripts/test-image.sh) on each.

## License

[MIT](LICENSE.md).
