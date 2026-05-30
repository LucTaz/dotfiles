# dotfiles

My personal development environment.

## Install

```bash
git clone https://github.com/LucTaz/dotfiles.git ~/Repos/github.com/LucTaz/dotfiles
cd ~/Repos/github.com/LucTaz/dotfiles
./bootstrap.sh
exec zsh
```

`bootstrap.sh` is idempotent, safe to re-run after pulling updates.

1. Installs Homebrew if missing.
2. Installs everything in `Brewfile`.
3. Installs [`prek`](https://github.com/j178/prek) (Rust pre-commit replacement, bundles gitleaks).
4. Runs `stow .` to symlink the tracked dotfiles into `$HOME` (target set in `.stowrc`; `.stow-local-ignore` keeps repo-management files out).
5. Clones the `tmux` plugin manager (tpm) and installs plugins.
6. Installs `prek` hooks into this repo for secret scanning on commit.
7. Headless-syncs Neovim plugins via `lazy.nvim`.

## Layout

This repo mirrors `$HOME`: `stow` creates symlinks from `$HOME/<path>` to `dotfiles/<path>`. To track a new config file, drop it in the right place and add a `!` rule for it in the allowlist `.gitignore`.

## Secrets

Personal secrets live in `~/.secrets` (sourced by `.zshrc` if present) and are **never** tracked. `prek` runs gitleaks as a pre-commit hook to catch accidents.
