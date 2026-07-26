#!/usr/bin/env bash
set -euo pipefail

repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P)
test_home=$(mktemp -d "${TMPDIR:-/tmp}/settings-setup.XXXXXX")
trap 'rm -rf -- "$test_home"' EXIT

"$repo/setup" --target "$test_home" >/dev/null

[[ -L "$test_home/.zshrc" ]]
[[ -L "$test_home/.gitconfig" ]]

dry_output=$(HOME="$test_home" "$repo/setup" --dry)
[[ "$dry_output" == *"duti -s dev.zed.Zed public.plain-text all"* ]]
[[ "$dry_output" == *"duti -s dev.zed.Zed .md all"* ]]
[[ "$dry_output" != *"duti -s dev.zed.Zed .html all"* ]]
[[ "$dry_output" == *"duti -s app.zen-browser.zen public.html all"* ]]
