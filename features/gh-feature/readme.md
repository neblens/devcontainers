# GitHub CLI integration

Installs the GitHub CLI (via the `github-cli` feature).

## Logging in

The first time a project's container starts, log in and hand git the token:

```sh
gh auth login
gh auth setup-git
```

`gh auth setup-git` writes to `~/.gitconfig`, which a rebuild loses.
The login itself is kept, so each later create runs `gh auth setup-git` again on its own, and git keeps pushing and pulling with the gh token.

A project with several accounts picks the active one with `gh auth switch`, the choice is kept with the login.

## What is kept between rebuilds

| Folder         | Stored in                            | Shared with |
| :------------- | :----------------------------------- | :---------- |
| `~/.config/gh` | volume `${devcontainerId}-gh-config` | nothing     |

Each project logs in with its own token, scoped to that project, so the login is never shared.
