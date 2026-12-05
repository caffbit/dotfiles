#!/usr/bin/env bash
set -euo pipefail

npx skills add vercel-labs/agent-browser -g -a pi -y
pi install npm:@agnishc/edb-context-viewer
pi install npm:pi-web-access
pi install npm:@gotgenes/pi-permission-system
pi install npm:@juicesharp/rpiv-ask-user-question
pi install npm:@dietrichgebert/ponytail

TARGET_PATH=~/dotfiles/pi-packages/packages
pi install $TARGET_PATH/pi-test-agent
pi install $TARGET_PATH/pi-clarify
pi install $TARGET_PATH/pi-implement
 
mkdir -p ~/.pi/agent/extensions
cp ~/.local/share/mise/installs/pi/latest/pi/examples/extensions/handoff.ts ~/.pi/agent/extensions/handoff.ts
cp -r ~/.local/share/mise/installs/pi/latest/pi/examples/extensions/plan-mode ~/.pi/agent/extensions/plan-mode
