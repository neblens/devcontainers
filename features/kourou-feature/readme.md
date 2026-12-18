# Kourou CLIs

Installs `kourou` and `kouadm`, the [Kourou](https://github.com/neblens/kourou) command-line clients, with `go install` into `/usr/local/bin` when the image is built.

Needs Go, from the official [`go` feature](https://github.com/devcontainers/features/tree/main/src/go) or an image that has it, such as [`go`](../../images/go/readme.md).
Kourou's `cli` module asks for Go 1.27, an older Go downloads that toolchain to build it.

## Options

| Option    | Default  | Installs                                                |
| :-------- | :------- | :------------------------------------------------------ |
| `version` | `latest` | This version of the `cli` module, such as `v0.1.0-rc.7` |

```json
"features": {
	"ghcr.io/neblens/devcontainers/kourou-feature:1": {
		"version": "v0.1.0-rc.7"
	}
}
```

`latest` is resolved when the image is built, the weekly rebuild picks up new releases.

## Logging in

Each CLI keeps its profiles in its own folder, `kourou profiles add` and an operator profile from `kouadm` write there, see the [Kourou documentation](https://github.com/neblens/kourou/tree/main/docs).
`KOUROU_HOME`, `KOUADM_HOME` or `--home` point a command at another folder.

## What is kept between rebuilds

| Folder             | Stored in                                | Shared with |
| :----------------- | :--------------------------------------- | :---------- |
| `~/.config/kourou` | volume `${devcontainerId}-kourou-config` | nothing     |
| `~/.config/kouadm` | volume `${devcontainerId}-kouadm-config` | nothing     |

The profiles hold API keys and client certificates, so each project keeps its own, never shared.
