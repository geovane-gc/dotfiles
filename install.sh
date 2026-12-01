#!/usr/bin/env bash
# Restores this machine setup on a fresh macOS install.
# Safe to re-run: existing files are moved to <file>.bak before being linked.
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

LINKS=(
  .zshrc .zprofile .zshenv .profile .bashrc .fzf.zsh .fzf.bash .gitconfig
  .config/git/ignore
  .config/ghostty/config
)

link() {
  local src="$DOTFILES/$1" dst="$HOME/$1"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then mv "$dst" "$dst.bak"; fi
  ln -sfn "$src" "$dst"
  echo "linked $dst"
}

# 1. Homebrew and everything in the Brewfile (formulae, casks, VS Code extensions)
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DOTFILES/Brewfile"

# 2. Rust (rustup). The dotfiles already source ~/.cargo/env, so the installer leaves them alone.
if ! command -v rustup >/dev/null 2>&1 && [ ! -x "$HOME/.cargo/bin/rustup" ]; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
fi

# 3. Oh My Zsh, its custom plugins and the Dracula theme
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"
while read -r path url; do
  [ -d "$ZSH_CUSTOM/$path" ] || git clone --depth 1 "$url" "$ZSH_CUSTOM/$path"
done < "$DOTFILES/oh-my-zsh/custom-repos.txt"
ln -sfn "$ZSH_CUSTOM/themes/dracula/dracula.zsh-theme" "$ZSH_CUSTOM/themes/dracula.zsh-theme"

# 4. Dotfiles
for f in "${LINKS[@]}"; do link "$f"; done

echo
echo "Done. Manual steps left: see README.md (Orca, VS Code settings, SSH keys, Claude Code)."
