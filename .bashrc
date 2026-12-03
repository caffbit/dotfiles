export PATH="$HOME/.local/bin:$PATH"
export VISUAL="vi"
export EDITOR="vi"
export DISABLE_TELEMETRY=1
export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34:st=01;34"

stty -ixon

# mise
# https://github.com/jdx/mise
if command -v mise >/dev/null 2>&1; then eval "$(command mise activate bash)"; fi

# worktrunk
# https://github.com/max-sixty/worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init bash)"; fi
