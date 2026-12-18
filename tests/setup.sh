#!/usr/bin/env bash
set -euo pipefail

repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P)
test_home=$(mktemp -d "${TMPDIR:-/tmp}/settings-setup.XXXXXX")
missing_home=$(mktemp -d "${TMPDIR:-/tmp}/settings-missing.XXXXXX")
collision_home=$(mktemp -d "${TMPDIR:-/tmp}/settings-collision.XXXXXX")
trap 'rm -rf -- "$test_home" "$missing_home" "$collision_home"' EXIT

mkdir -p \
  "$test_home/Library/Application Support/zen/Profiles/test.default" \
  "$test_home/Library/DBeaverData/workspace6/.metadata/.plugins/org.eclipse.core.runtime/.settings"
printf '%s\n' \
  '[InstallTest]' \
  'Default=Profiles/test.default' \
  > "$test_home/Library/Application Support/zen/profiles.ini"
printf '%s\n' \
  'eclipse.preferences.version=1' \
  'org.eclipse.jface.textfont=1|Menlo|13.0|0|COCOA|1|Menlo-Regular;' \
  > "$test_home/Library/DBeaverData/workspace6/.metadata/.plugins/org.eclipse.core.runtime/.settings/org.eclipse.ui.workbench.prefs"

"$repo/setup" --target "$test_home" >/dev/null

[[ -L "$test_home/.zshrc" ]]
[[ -L "$test_home/.gitconfig" ]]
[[ -L "$test_home/.config/bat/config" ]]
[[ -L "$test_home/.config/zed/settings.json" ]]
[[ -L "$test_home/.config/zed/keymap.json" ]]
[[ -L "$test_home/.config/zed/tasks.json" ]]
[[ -L "$test_home/Library/Application Support/com.mitchellh.ghostty/config.ghostty" ]]
[[ -L "$test_home/Library/Application Support/zen/Profiles/test.default/user.js" ]]
grep -Fq \
  'org.eclipse.jface.textfont=1|Operator Mono Lig|13.0|0|COCOA|1|OperatorMonoLig-Book;' \
  "$test_home/Library/DBeaverData/workspace6/.metadata/.plugins/org.eclipse.core.runtime/.settings/org.eclipse.ui.workbench.prefs"

dry_output=$(HOME="$test_home" "$repo/setup" --dry)
[[ "$dry_output" == *"duti -s dev.zed.Zed-Preview public.plain-text all"* ]]
[[ "$dry_output" == *"duti -s dev.zed.Zed-Preview .md all"* ]]
[[ "$dry_output" != *"duti -s dev.zed.Zed-Preview .html all"* ]]
[[ "$dry_output" == *"duti -s app.zen-browser.zen public.html all"* ]]

if "$repo/setup" --target "$missing_home" >/dev/null 2>&1; then
  printf 'setup unexpectedly accepted missing app profiles\n' >&2
  exit 1
fi

printf 'conflict\n' > "$collision_home/.zshrc"
if "$repo/setup" --target "$collision_home" >/dev/null 2>&1; then
  printf 'setup unexpectedly replaced a conflicting destination\n' >&2
  exit 1
fi
