# Run with: brew bundle --file=Brewfile

# Shell + prompt
brew "zsh"
brew "starship"
brew "eza"           # used by `ll`/`tree` aliases in .zshrc
brew "direnv"
brew "jq"            # used by `myip` alias in .zshrc
brew "yq"
brew "nvm"

# Search
brew "ripgrep"
brew "fzf"

# Language toolchains
brew "uv"            # Python package/env manager
brew "go"

# Editor + multiplexer
brew "neovim"
brew "tmux"

# Neovim language servers and formatters.
# Previously installed at runtime by mason.nvim; declared here instead so the
# editor either works or fails loudly on a fresh machine.
brew "gopls"                 # Go language server
brew "goimports"             # Go imports, first formatter in the Go chain
brew "golines"               # Go line wrapper, runs gofumpt underneath
brew "gofumpt"               # stricter gofmt, used by golines and gopls
brew "ruff"                  # Python linter/formatter + language server
brew "ty"                    # Python type checker language server
brew "lua-language-server"   # Lua language server, mostly for editing this config
brew "stylua"                # Lua formatter
brew "shfmt"                 # shell formatter

# Symlink manager
brew "stow"

# Git tooling
brew "git"
brew "gh"
brew "lazygit"
brew "git-delta"     # pager configured in lazygit config
brew "prek"          # fast Rust drop-in for pre-commit, runs gitleaks hook

# DB + container TUIs
brew "lazydocker"
brew "lazysql"

# Terminal emulator
cask "wezterm"

cask "maccy"
cask "unnaturalscrollwheels"

# Fonts
cask "font-lilex-nerd-font"          # terminal font set in .config/wezterm/wezterm.lua
cask "font-jetbrains-mono-nerd-font"
cask "font-inter"
