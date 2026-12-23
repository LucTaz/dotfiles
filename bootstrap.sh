#!/usr/bin/env bash
# Bootstrap a fresh macOS machine from this dotfiles repo.
# Usage: cd ~/path/to/dotfiles && ./bootstrap.sh
# Idempotent — safe to re-run after pulling updates.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DOTFILES_DIR"

echo "==> Bootstrapping from $DOTFILES_DIR"

# 1. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "==> Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# 2. Brewfile packages
echo "==> Installing Brewfile packages"
brew bundle --file="$DOTFILES_DIR/Brewfile"

# 2. Stow dotfiles into $HOME (target is set in .stowrc)
echo "==> Linking dotfiles into \$HOME with stow"
# These must be real folders: the apps also write history and caches in them
mkdir -p "$HOME/.claude" "$HOME/.config/zed"
stow --restow --verbose=1 .

# 3. tmux plugin manager (XDG location)
TPM_DIR="$HOME/.config/tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
  echo "==> Installing tmux plugin manager"
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
fi
"$TPM_DIR/bin/install_plugins" || true

# 4. Install prek hooks into this repo
echo "==> Installing prek hooks"
prek install

echo
echo "==> Done. Open a new shell or run: exec zsh"
