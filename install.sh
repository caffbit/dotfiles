#!/bin/bash
export XDG_CONFIG_HOME="$HOME"/.config
mkdir -p "$XDG_CONFIG_HOME"

# oh-my-zsh custom dir
export ZSH_CUSTOM_DIR="${ZSH_CUSTOM_DIR:-$HOME/.oh-my-zsh/custom}"
mkdir -p "$ZSH_CUSTOM_DIR/plugins"

# Create symbolic links
ln -sf "$HOME/dotfiles/.zshrc" "$HOME"/.zshrc
ln -sf "$HOME/dotfiles/.gitconfig" "$HOME/.gitconfig"
ln -sf "$HOME/dotfiles/lazygit" "$XDG_CONFIG_HOME"/lazygit
ln -sf "$HOME/dotfiles/worktrunk" "$XDG_CONFIG_HOME"/worktrunk
ln -sf "$HOME/dotfiles/tuicr" "$XDG_CONFIG_HOME"/tuicr

# Zsh plugins
[ ! -d "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting" ] &&
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting"

# Pure prompt
[ ! -d "$ZSH_CUSTOM_DIR/plugins/pure" ] && \
  git clone https://github.com/sindresorhus/pure.git "$ZSH_CUSTOM_DIR/plugins/pure"

# Tmux
mkdir -p "$XDG_CONFIG_HOME/tmux"
ln -sf "$HOME/dotfiles/tmux/tmux.conf" "$XDG_CONFIG_HOME"/tmux/tmux.conf

# Vim
cp -r "$HOME/dotfiles/.vim" "$HOME"

# AI Agents
# mkdir -p "$HOME/.pi/agent"
# ln -sf "$HOME/dotfiles/.pi/agent/themes" "$HOME"/.pi/agent/themes
# ln -sf "$HOME/dotfiles/AGENTS.md" "$HOME"/.pi/agent/APPEND_SYSTEM.md
# cp "$HOME/dotfiles/.pi/agent/settings.json" "$HOME"/.pi/agent/settings.json

# mkdir -p "$HOME/.pi/agent/extensions/pi-permission-system"
# ln -sf "$HOME/dotfiles/.pi/agent/extensions/pi-permission-system/config.json" "$HOME"/.pi/agent/extensions/pi-permission-system/config.json

# mkdir -p "$HOME/.pi/agent/extensions/pi-test-agent"
# ln -sf "$HOME/dotfiles/.pi/agent/extensions/pi-test-agent/config.json" "$HOME"/.pi/agent/extensions/pi-test-agent/config.json

# ticket
# mkdir -p "$HOME/.local/bin"
# ln -sf "$HOME/dotfiles/ticket/ticket" "$HOME"/.local/bin/tk
# ln -sf "$HOME"/dotfiles/ticket/plugins/* "$HOME"/.local/bin

# mise
ln -sf "$HOME/dotfiles/mise" "$XDG_CONFIG_HOME"/mise
mise install

