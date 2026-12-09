#!/usr/bin/env bash

set -e

# ~/.gitconfig is lost on rebuild, the gh login is not: git gets gh as its credential helper again.
if gh auth token >/dev/null 2>&1; then
	gh auth setup-git
fi
