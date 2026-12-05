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

# Submodules
if [[ -f .gitmodules ]] && command -v git >/dev/null 2>&1; then
  git submodule update --init --recursive --depth 1
fi

# Core symlinks
mkdir -p "$XDG_CONFIG_HOME"
link_force "$DOTFILES_DIR/.gitconfig"        "$HOME/.gitconfig"
link_force "$DOTFILES_DIR/.gitignore-global" "$HOME/.gitignore-global"
link_force "$DOTFILES_DIR/lazygit"           "$XDG_CONFIG_HOME/lazygit"
link_force "$DOTFILES_DIR/worktrunk"         "$XDG_CONFIG_HOME/worktrunk"
link_force "$DOTFILES_DIR/tuicr"             "$XDG_CONFIG_HOME/tuicr"
link_force "$DOTFILES_DIR/tmux/tmux.conf"    "$XDG_CONFIG_HOME/tmux/tmux.conf"
link_force "$DOTFILES_DIR/mise"              "$XDG_CONFIG_HOME/mise"

# .zshrc
if [[ -f "$HOME/.zshrc" ]] && ! grep -Fxq -- "[[ -f \"$DOTFILES_DIR/.zshrc\" ]] && source \"$DOTFILES_DIR/.zshrc\"" "$HOME/.zshrc"; then printf '\n[[ -f "%s/.zshrc" ]] && source "%s/.zshrc"\n' "$DOTFILES_DIR" "$DOTFILES_DIR" >> "$HOME/.zshrc"; fi

# .bashrc
if [[ -f "$HOME/.bashrc" ]] && ! grep -Fxq -- "[[ -f \"$DOTFILES_DIR/.bashrc\" ]] && source \"$DOTFILES_DIR/.bashrc\"" "$HOME/.bashrc"; then printf '\n[[ -f "%s/.bashrc" ]] && source "%s/.bashrc"\n' "$DOTFILES_DIR" "$DOTFILES_DIR" >> "$HOME/.bashrc"; fi

# Vim
if [[ -d "$DOTFILES_DIR/vim" ]]; then
  rm -rf "$HOME/.vim"
  cp -a "$DOTFILES_DIR/vim" "$HOME/.vim"
fi

# Pi
if [[ -d "$DOTFILES_DIR/pi" && ! -e "$HOME/.pi" ]]; then
  cp -a "$DOTFILES_DIR/pi" "$HOME/.pi"
fi

# Ticket
if [[ -f "$DOTFILES_DIR/ticket/ticket" ]]; then
  [[ -d "$HOME/.local/bin" ]] || mkdir -p "$HOME/.local/bin"
  link_force "$DOTFILES_DIR/ticket/ticket" "$HOME/.local/bin/tk"
  for plugin in "$DOTFILES_DIR"/ticket/plugins/ticket-*; do
    [[ -f "$plugin" && -x "$plugin" ]] || continue
    link_force "$plugin" "$HOME/.local/bin/$(basename "$plugin")"
  done
fi

# Toolchain (mise)
if command -v mise >/dev/null 2>&1; then
  mise trust --all --yes >/dev/null 2>&1 || true
  mise install --yes
fi
