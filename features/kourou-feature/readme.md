# Kourou CLIs

Installs `kourou` and `kouadm`, the [Kourou](https://github.com/neblens/kourou) command-line clients, into `/usr/local/bin` when the image is built.
Both come from the archives of a [Kourou release](https://github.com/neblens/kourou/releases), for the image's architecture, checked against the release's `SHA256SUMS`.

## Options

| Option    | Default  | Installs                                   |
| :-------- | :------- | :----------------------------------------- |
| `version` | `latest` | This Kourou release, such as `v0.1.0-rc.7` |

```json
"features": {
	"ghcr.io/neblens/devcontainers/kourou-feature:1": {
		"version": "v0.1.0-rc.7"
	}
}
```

`latest` is the newest release, pre-releases included, resolved when the container is built: a rebuild picks up new releases, a pinned `version` changes only when edited.

## Logging in

Each CLI keeps its profiles in its own folder, `kourou profiles add` and an operator profile from `kouadm` write there, see the [Kourou documentation](https://github.com/neblens/kourou/tree/main/docs).
`KOUROU_HOME`, `KOUADM_HOME` or `--home` point a command at another folder.

## What is kept between rebuilds

| Folder             | Stored in                                | Shared with |
| :----------------- | :--------------------------------------- | :---------- |
| `~/.config/kourou` | volume `${devcontainerId}-kourou-config` | nothing     |
| `~/.config/kouadm` | volume `${devcontainerId}-kouadm-config` | nothing     |

The profiles hold API keys and client certificates, so each project keeps its own, never shared.
