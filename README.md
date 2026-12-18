# Settings

Public, commented configuration for a macOS development laptop. The repository can bootstrap a new machine, but every source is deliberately readable and usable without the installer.

Personal identity, credentials, tokens, absolute home paths, and Neovim configuration are not stored here.

## Bootstrap a new laptop

1. Install [Homebrew](https://brew.sh/) with its official installer.
2. From this repository, run `brew bundle --file Brewfile`. Homebrew installs applications and command-line tools.
3. Launch Zen and DBeaver once so they create their profile and workspace.
4. Run `./setup` to link the public configuration, apply the app preferences, make Zed Preview the default for code and text files, and keep Zen as the web browser.
5. Open a new login shell and run `mise install` to install Go, Java, Node.js, Python, and the Vercel CLI from [config/mise.toml](config/mise.toml).

The Brewfile installs `mise` itself. mise owns the language runtimes, so the Brewfile intentionally does not install separate Homebrew copies of Go, Java, Node.js, or Python.

MacTeX changes the shell path through `/etc/paths.d`; restart the terminal after the first installation.

## Installer

```text
./setup [--dry] [--target DIR] [--help]
```

- `--dry` prints every proposed link without changing files.
- `--target DIR` treats another directory as the home directory, which is useful for testing.
- Repeated runs leave correct links unchanged.
- Package installation remains separate and explicit through `brew bundle`.

The installer assumes Brewfile dependencies and initialized application profiles exist. It uses relative links to individual files and fails on conflicting destinations. When targeting the real home directory it also uses `duti` to make Zed Preview the macOS handler for common code and text formats and Zen the handler for HTML and web links.

## Read or install files manually

The repository uses visible names even when an application requires a hidden destination.

| Readable source | Normal destination | Purpose |
| --- | --- | --- |
| [`config/zprofile`](config/zprofile) | `~/.zprofile` | Login-shell paths and XDG directories |
| [`config/zshrc`](config/zshrc) | `~/.zshrc` | Interactive shell behavior and tool integrations |
| [`config/zsh-plugins.txt`](config/zsh-plugins.txt) | `~/.zsh_plugins.txt` | Antidote plugin list |
| [`config/gitconfig`](config/gitconfig) | `~/.gitconfig` | Public Git behavior without identity |
| [`config/bat/config`](config/bat/config) | `~/.config/bat/config` | Terminal ANSI colors inherited from Ghostty |
| [`config/ghostty/config`](config/ghostty/config) | `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` | Ghostty font, Monokai Pro theme, and window behavior |
| [`config/mise.toml`](config/mise.toml) | `~/.config/mise/config.toml` | Go, Java, Node.js, Python, and Vercel CLI versions |
| [`config/starship.toml`](config/starship.toml) | `~/.config/starship.toml` | Shell prompt |
| [`config/zed/settings.json`](config/zed/settings.json) | `~/.config/zed/settings.json` | Zed Preview fonts, Monokai Pro CE theme, Vim mode, diagnostics, LSP, and Agent profiles |
| [`config/zed/keymap.json`](config/zed/keymap.json) | `~/.config/zed/keymap.json` | Zed Preview tab switching with Cmd shortcuts |
| [`config/zed/tasks.json`](config/zed/tasks.json) | `~/.config/zed/tasks.json` | Global Gradle and GitUI tasks |

Zen's generated profile name is machine-specific, so the installer finds the active profile and links [`config/zen/user.js`](config/zen/user.js) there. DBeaver keeps fonts inside its workspace preferences, so the installer merges only the four font keys from [`config/dbeaver/fonts.prefs`](config/dbeaver/fonts.prefs).

## Appearance

Install the licensed Söhne, Tiempos Text, and Operator Mono Lig fonts separately before running the installer. The repository references their family names but does not redistribute font files.

- Söhne is the application interface and sans-serif font.
- Tiempos Text is the prose and serif font.
- Operator Mono Lig is the code, terminal, SQL, and monospace font.
- Ghostty supplies Monokai Pro's ANSI palette to bat, Delta, and GitUI.

Raw theme and font files remain local.

To copy a file instead of linking it, use the table directly. For example:

```sh
cp config/mise.toml ~/.config/mise/config.toml
```

To create the same kind of relative link as the installer, run it once with `--dry` to see every source and destination first.

## Private Git identity

The public Git configuration includes `~/.gitconfig.local`. Create that private file directly; the installer does not migrate identity from another configuration.

To create it manually:

```sh
git config --file ~/.gitconfig.local --edit
chmod 600 ~/.gitconfig.local
```

GitHub authentication remains in the macOS Keychain and GitHub CLI credential helper; no credential value is stored in the public configuration.

## Private shell helpers

The interactive shell loads `~/.zshrc.local` when it exists. Keep machine-specific aliases, internal endpoints, and operational helpers there so they remain private while the public shell configuration stays reproducible.

## Project templates

The [`templates`](templates) directory contains reusable, commented defaults:

- `editorconfig` for whitespace and encoding rules.
- `gitattributes` for consistent LF line endings.
- `lint-staged.config.cjs` for linting, formatting, and type-checking staged TypeScript.
- `prettier.config.cjs` for shared formatting preferences.

The `fetch-config` zsh function downloads them safely, retains an existing destination as a timestamped backup, and accepts these names:

```sh
fetch-config editorconfig
fetch-config gitattributes
fetch-config lint-staged
fetch-config prettier
```

## What is intentionally excluded

- Neovim configuration is maintained separately.
- Git name, email, credentials, and tokens remain local.
- Corporate-managed applications, Apple App Store applications, and vendor-only hardware utilities remain outside Homebrew.
- Licensed font files and raw Monokai Pro theme files remain local.

## License

[MIT](LICENSE)
