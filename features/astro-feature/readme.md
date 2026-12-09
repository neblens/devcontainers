# Astro

Adds the VS Code extensions for an [Astro](https://astro.build) or [Starlight](https://starlight.astro.build) site:

- `astro-build.astro-vscode`;
- `biomejs.biome`.

Depends on [`node-feature`](../node-feature/readme.md), which installs Astro from the repository's `package.json`, and [`playwright-feature`](../playwright-feature/readme.md), to test the site.
Both are referenced as `../../../features/<id>`, resolved from the folder of the image's `devcontainer.json`, so the feature only works in an image of this repository.

## What is kept between rebuilds

Nothing.
