# Project

- Dev Container features and images for Neblens repos, internal use only.
- Features live in `features/<id>/`, images in `images/<id>/.devcontainer/`, built with `devcontainer build` from the repo root.
- `base` carries what every container shares, the other images add their language with a feature, never an upstream template or `mcr.microsoft.com/devcontainers` image.
- This repo's own container, `.devcontainer/`, uses the published `node` image.
- The remote user is `code`, UID 1000, feature mounts hardcode `/home/code`.

# Workflow

- Everything is written in English, file names included.
- A comment says why, never what the code already tells.
- The pre-commit hook runs Biome on staged files, `pnpm check:fix` applies the safe fixes.
- A container change is checked by rebuilding it, "Dev Containers: Rebuild Container".
- A GitHub Actions step calls a script in `scripts/`, never inline bash beyond a single command.
- A pull request changes features or images, never both, `scripts/check-pr-scope.sh` enforces it.
- `devcontainer-lock.json` is generated, never edited by hand.
- Feature and spec documentation goes through context7 or [containers.dev](https://containers.dev/implementors/json_reference/), never the model's memory.
- A Claude Code plugin is added in `.claude/settings.json`, `extraKnownMarketplaces` then `enabledPlugins`, and installed by the `claude-code-feature` `post-create.sh` on rebuild.

# Pitfalls

- A feature extends `PATH` in its own `containerEnv`, never in a shell rc file: a `devcontainer.json` `containerEnv` wipes it.
- An image's `remoteEnv` replaces the base one, so its `PATH` starts with `${containerEnv:PATH}`.
- The `null` entries in `images/base` `remoteEnv` and its `dockerCredentialHelper: false` keep host credentials out, never remove them.
- Feature volumes are shared by every project, except the `gh` token, `~/.claude.json` is lost on rebuild.
- A dependency goes in the `pnpm-workspace.yaml` catalog, referenced with `catalog:`.
- `minimumReleaseAge` rejects releases less than three days old, a frequent cause of install failures.
