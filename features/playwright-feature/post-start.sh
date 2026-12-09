#!/usr/bin/env bash

set -e

# Only a repository that depends on Playwright gets a browser, the version its lockfile pins.
if [ -x node_modules/.bin/playwright ]; then
	pnpm exec playwright install chromium
fi
