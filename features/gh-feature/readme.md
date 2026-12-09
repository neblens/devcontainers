# GitHub CLI integration

Installs the GitHub CLI (via the `github-cli` feature).

## Logging in

The first time a project's container starts, log in:

```sh
gh auth login
```

The image's system git config already hands git the gh token for `github.com` and `gist.github.com`.
`~/.gitconfig` is left to the Dev Containers extension, which copies the host's when it is absent.

A project with several accounts picks the active one with `gh auth switch`, the choice is kept with the login.

## What is kept between rebuilds

| Folder         | Stored in                            | Shared with |
| :------------- | :----------------------------------- | :---------- |
| `~/.config/gh` | volume `${devcontainerId}-gh-config` | nothing     |

Each project logs in with its own token, scoped to that project, so the login is never shared.
