eval "$(starship init zsh)"

# Set the directory we want to store zinit and pliugins
ZINIT_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "${ZINIT_HOME}" ]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
# zinit light Aloxaf/fzf-tab
# zinit light jirutka/zsh-shift-select
zstyle ':completion:*' matcher-list 'l:|=* r:|=*'
# Shell history
HISTSIZE=5000
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[ -d "${HISTFILE:h}" ] || mkdir -p "${HISTFILE:h}"
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Load zsh-completions
autoload -U compinit && compinit


WORDCHARS='*?_-.[]~=&;!#$%^(){}<>'
# bindkey '^[[1;3D' backward-word
# bindkey '^[[1;3C' forward-word
# bindkey '^[[A' up-line-or-search
# bindkey '^[[B' down-line-or-search
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[[1;5C" vi-forward-word
bindkey "^[[1;5D" vi-backward-word
bindkey -s "^[[1;5A" "^[[1;2A"  # Ctrl+Up Arrow for selecting text
bindkey -s "^[[1;5B" "^[[1;2B"  # Ctrl+Down Arrow for selecting text
bindkey '^P' history-beginning-search-backward  # Ctrl+P to cycle backward
bindkey '^N' history-beginning-search-forward  # Ctrl+N to cycle forward
bindkey '^[[A' history-search-backward  # Up arrow
bindkey '^[[B' history-search-forward  # Down arrow


# --------- PATH setup
path=(
    $path                           # Keep existing PATH entries
    $HOME/bin
    $HOME/.local/bin
    $GOPATH/bin
)

# Remove duplicate entries and non-existent directories
typeset -U path
path=($^path(N-/))
export PATH

# --------- Python
# Prevent pip from installing packages outside of an venv
export PIP_REQUIRE_VIRTUALENV=true

# Install Direnv
eval "$(direnv hook zsh)"

# --------- Secrets
[ -f "$HOME/.secrets" ] && source "$HOME/.secrets"

# --------- Aliasses
alias myip="curl -s ipinfo.io | jq -r '.ip'"
alias ls="ls --color"
alias ll='eza -la --color=always --group-directories-first --icons --git'
alias tree='eza --tree'
alias dot="cd ~/Repos/github.com/LucTaz/dotfiles"
alias vim="nvim"
alias vi="nvim"
alias n="nvim"

# Give one command the GitHub token for private packages: npm-auth npm install
# The space at the end lets zsh expand an alias after it
alias npm-auth='NODE_AUTH_TOKEN="$(gh auth token)" '

[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Load Nix if it is not on PATH. A shell can inherit the "already loaded" marker of Nix without
# its PATH, and then nix-daemon.sh does nothing. So remove the marker first
if ! command -v nix >/dev/null && [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
  unset __ETC_PROFILE_NIX_SOURCED
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi
