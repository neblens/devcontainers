#!/usr/bin/env bash

set -e

if [ -f package.json ]; then
	pnpm install
fi
