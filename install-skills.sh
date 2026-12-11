#!/usr/bin/env bash
set -euo pipefail

npx skills add vercel-labs/agent-browser -g -a pi -y -q
pi install npm:@agnishc/edb-context-viewer
pi install npm:pi-web-access
pi install npm:@gotgenes/pi-permission-system
pi install npm:@gotgenes/pi-subagents
pi install npm:@juicesharp/rpiv-ask-user-question
pi install npm:@narumitw/pi-usage
pi install git:github.com/alexgreensh/token-optimizer

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET_PATH="$DOTFILES_DIR/pi-packages/packages"
TMUX_CONF="$HOME/.config/tmux/tmux.conf"

if [[ -f "$TMUX_CONF" ]]; then
  pi install "$TARGET_PATH/tmux-pi-hatch"

  TMUX_PLUGIN_LINE="run-shell $TARGET_PATH/tmux-pi-hatch/pi_hatch.tmux"
  if ! grep -Fqx -- "$TMUX_PLUGIN_LINE" "$TMUX_CONF"; then
    printf '\n%s\n' "$TMUX_PLUGIN_LINE" >> "$TMUX_CONF"
  fi
fi

mkdir -p "$HOME/.pi/agent/extensions"
cp "$HOME/.local/share/mise/installs/pi/latest/pi/examples/extensions/handoff.ts" "$HOME/.pi/agent/extensions/handoff.ts"
