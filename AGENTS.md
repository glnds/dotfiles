# Dotfiles

Personal dotfiles for a terminal-based dev environment on macOS. Speed and staying lightweight is
the priority.

## Workflow

Solo repo — trunk-based development, commit directly to `master`. No branches or PRs.

## Core Stack

- **Fish** shell (`.config/fish/`)
- **Neovim** via LazyVim (`.config/nvim/`)
- **tmux** terminal multiplexer (`.tmux.conf`)
- **Ghostty** terminal emulator (`.config/ghostty/`)

## Tool Management

CLI tooling is managed by **mise** (`.config/mise/`, split across `conf.d/` by role). Releases are
gated by `minimum_release_age` so new versions settle before they install.

**Homebrew is the fallback, not the default.** A tool belongs in the `Brewfile` only when mise
cannot install it — in practice, when upstream ships no prebuilt `aarch64-apple-darwin` binary, so
no mise binary backend (aqua/ubi/github) can fetch it. For those tools the mise `asdf` plugin falls
back to third-party rebuilds (cargo-quickinstall) that 404 on fresh releases, and `cargo:` would
compile from source — both worse than a Homebrew bottle on a speed/lightweight setup. Beyond the
bootstrap and macOS-only sections, the current members are `btop`, `eza`. Give each such Brewfile
line a one-line reason.

## Directory Structure

```text
.config/
  fish/        # shell config, aliases, exports, utils
  nvim/        # LazyVim-based neovim config
  (repo root)  # .tmux.conf — multiplexer config
  ghostty/     # terminal emulator config
  git/         # git config
  gh/          # GitHub CLI config
  yazi/        # file manager config (bookmarks)
  herdr/       # agent workspace manager config (config.toml only; rest is runtime state)
```

## Fish Config

- `config.fish` — main config, sources aliases/exports/utils
- `aliases.fish` — aliases and shell functions
- `export.fish` — environment variables and PATH
- `secrets.fish` — local secrets (not tracked)
- Ghostty launches tmux directly (`command` in `.config/ghostty/config`), tmux runs fish
