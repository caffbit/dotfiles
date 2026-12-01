#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CUSTOM_DIR="${ZSH_CUSTOM_DIR:-$HOME/.oh-my-zsh/custom}"

cd "$DOTFILES_DIR"

link_force() {
  local src="$1"
  local dst="$2"
  [[ -e "$src" || -L "$src" ]] || return 0
  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  ln -s "$src" "$dst"
}

clone_if_missing() {
  local repo="$1"
  local dst="$2"
  [[ -d "$dst" ]] && return 0
  mkdir -p "$(dirname "$dst")"
  git clone --depth 1 "$repo" "$dst"
}

# 1. Submodules
if [[ -f .gitmodules ]] && command -v git >/dev/null 2>&1; then
  git submodule update --init --recursive --depth 1
fi

# 2. Core symlinks
mkdir -p "$XDG_CONFIG_HOME"
link_force "$DOTFILES_DIR/.zshrc"            "$HOME/.zshrc"
link_force "$DOTFILES_DIR/.gitconfig"        "$HOME/.gitconfig"
link_force "$DOTFILES_DIR/lazygit"           "$XDG_CONFIG_HOME/lazygit"
link_force "$DOTFILES_DIR/worktrunk"         "$XDG_CONFIG_HOME/worktrunk"
link_force "$DOTFILES_DIR/tuicr"             "$XDG_CONFIG_HOME/tuicr"
link_force "$DOTFILES_DIR/tmux/tmux.conf"    "$XDG_CONFIG_HOME/tmux/tmux.conf"
link_force "$DOTFILES_DIR/mise"              "$XDG_CONFIG_HOME/mise"

# 3. Vim
if [[ -d "$DOTFILES_DIR/.vim" ]]; then
  rm -rf "$HOME/.vim"
  cp -a "$DOTFILES_DIR/.vim" "$HOME/.vim"
fi

# 4. Zsh plugins & prompt
if command -v git >/dev/null 2>&1; then
  clone_if_missing "https://github.com/zsh-users/zsh-syntax-highlighting.git" "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting"
  clone_if_missing "https://github.com/sindresorhus/pure.git"                 "$ZSH_CUSTOM_DIR/plugins/pure"
fi

# 5. Toolchain (mise)
if command -v mise >/dev/null 2>&1; then
  mise trust --all --yes >/dev/null 2>&1 || true
  mise install --yes
fi
