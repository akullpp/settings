#!/usr/bin/env bash
set -euo pipefail

repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P)
test_home=$(mktemp -d "${TMPDIR:-/tmp}/settings-setup.XXXXXX")
trap 'rm -rf -- "$test_home"' EXIT

"$repo/setup" --skip-vscode --target "$test_home" >/dev/null

[[ -L "$test_home/.zshrc" ]]
[[ ! -e "$test_home/Library/Application Support/Code/User/settings.json" ]]
[[ ! -e "$test_home/Library/Application Support/Code/User/keybindings.json" ]]
