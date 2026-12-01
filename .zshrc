# ============================================================
# Oh My Zsh
# ============================================================

export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"

ZSH_THEME="dracula"

# ============================================================
# Plugins
# ============================================================

plugins=(
  git

  # Productivity
  zsh-autosuggestions
  history-substring-search
  fzf
  zoxide

  # Development
  docker
  terraform
  aws
  gh

  # macOS
  brew
  sudo

  # Keep this last
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"


# ============================================================
# Homebrew
# ============================================================

if [[ -x "/opt/homebrew/bin/brew" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x "/usr/local/bin/brew" ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi


# ============================================================
# PATH
# ============================================================

export PATH="$HOME/bin:$HOME/.local/bin:$PATH"


# ============================================================
# Editor
# ============================================================

export EDITOR="code -w"
export VISUAL="code -w"


# ============================================================
# History
# ============================================================

HISTFILE="$HOME/.zsh_history"

HISTSIZE=100000
SAVEHIST=100000

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY


# ============================================================
# Zoxide
# ============================================================

eval "$(zoxide init zsh)"


# ============================================================
# FZF
# ============================================================

if command -v brew &>/dev/null && [[ -d "$(brew --prefix)/opt/fzf" ]]; then
  source "$(brew --prefix)/opt/fzf/shell/key-bindings.zsh"
  source "$(brew --prefix)/opt/fzf/shell/completion.zsh"
fi


# ============================================================
# Aliases
# ============================================================

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# General
alias c="clear"
alias ll="ls -lah"
alias la="ls -A"
alias l="ls -CF"

# Git
alias g="git"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline --graph --decorate"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"

# Docker
alias d="docker"
alias dc="docker compose"
alias dps="docker ps"
alias dpa="docker ps -a"

# Terraform
alias tf="terraform"
alias tfi="terraform init"
alias tfp="terraform plan"
alias tfa="terraform apply"
alias tfd="terraform destroy"

# GitHub CLI
alias ghp="gh pr"
alias ghi="gh issue"

# Homebrew
alias bi="brew install"
alias bu="brew update"
alias bup="brew upgrade"

# Python
alias python="python3"
alias pip="pip3"

# Claude Code (one config dir per account)
alias claude-work="claude"
alias claude-personal="CLAUDE_CONFIG_DIR=$HOME/.claude-pessoal claude"


# ============================================================
# Functions
# ============================================================

# Create directory and enter it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Extract archives
extract() {
  if [[ -f "$1" ]]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1" ;;
      *.tar.gz)  tar xzf "$1" ;;
      *.bz2)     bunzip2 "$1" ;;
      *.rar)     unrar x "$1" ;;
      *.gz)      gunzip "$1" ;;
      *.tar)     tar xf "$1" ;;
      *.tbz2)    tar xjf "$1" ;;
      *.tgz)     tar xzf "$1" ;;
      *.zip)     unzip "$1" ;;
      *.7z)      7z x "$1" ;;
      *)         echo "Cannot extract '$1'" ;;
    esac
  else
    echo "'$1' is not a valid file."
  fi
}


# ============================================================
# Zsh Options
# ============================================================

setopt AUTO_CD
setopt CORRECT
setopt INTERACTIVE_COMMENTS

unsetopt BEEP


# ============================================================
# Completion
# ============================================================

autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'


# ============================================================
# Prompt
# ============================================================

# Dracula theme handles the prompt

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
