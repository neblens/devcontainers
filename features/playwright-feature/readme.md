# Playwright

Installs the system libraries Playwright browsers need, with the [`playwright-deps` feature](https://github.com/postfinance/devcontainer-features/tree/main/src/playwright-deps), for Chromium, Firefox and WebKit.
On each start, runs `pnpm exec playwright install chromium` if the repository depends on Playwright.

Playwright itself comes from the repository's `package.json`, installed by [`node-feature`](../node-feature/readme.md), which an image lists beside this one.

## What is kept between rebuilds

| Folder                   | Stored in                                | Shared with             |
| :----------------------- | :--------------------------------------- | :---------------------- |
| `~/.cache/ms-playwright` | volume `devcontainers-shared-playwright` | all your dev containers |

Each Playwright version keeps its browsers in their own folder, so projects on different versions share the volume without conflict.

With Docker Compose, the shared volume is only shared if the compose file names it, see [the README](../../README.md#with-docker-compose).
