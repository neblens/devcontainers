# Go, Astro and Python image

[`go-astro`](../go-astro/readme.md) with Python 3.15, from the official `python` feature, for a Go project with an Astro or Starlight site and Python code.

The `python` feature installs Python in `/usr/local/python` with `pip`, and Python tools such as `black`, `mypy`, `pylint` and `pytest` through `pipx`.

## Use

```json
{
	"image": "ghcr.io/neblens/devcontainers/go-astro-python:1-1.27"
}
```

| Tag, for example | Follows                                    |
| :--------------- | :----------------------------------------- |
| `1-1.27`         | Image 1, the latest Go 1.27                |
| `1.2.3-1.27.5`   | Image 1.2.3, Go 1.27.5                     |
| `1`, `1.2.3`     | The image version, whatever Go it ships    |
| `1.27`, `1.27.5` | The Go version, whatever the image version |
| `sha-<commit>`   | The build of a commit                      |
| `latest`         | The latest build                           |

The tags follow Go, not Python.
The image version is in [`manifest.json`](manifest.json), its major changes on a breaking change.

## What is kept between rebuilds

| Folder                   | Stored in                                | Shared with             |
| :----------------------- | :--------------------------------------- | :---------------------- |
| `~/.claude`              | volume `devcontainers-shared-claude`     | all your dev containers |
| `~/.codex`               | volume `devcontainers-shared-codex`      | all your dev containers |
| `~/.config/gh`           | volume `${devcontainerId}-gh-config`     | nothing                 |
| `~/.cache/ms-playwright` | volume `devcontainers-shared-playwright` | all your dev containers |

The Go module, build and pip caches are not kept, a rebuild downloads the modules and packages again.

## Build

From the repository root:

```sh
devcontainer build --workspace-folder . \
  --config images/go-astro-python/.devcontainer/devcontainer.json \
  --image-name ghcr.io/neblens/devcontainers/go-astro-python:latest
```

It starts from `ghcr.io/neblens/devcontainers/go-astro:1`, build [`go-astro`](../go-astro/readme.md#build) first to test a change to it.
