export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8
export VISUAL="vi"
export EDITOR="vi"
export DISABLE_TELEMETRY=1
export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34:st=01;34"

# Oh My Zsh
# https://github.com/ohmyzsh/ohmyzsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh

# Pure theme
# https://github.com/sindresorhus/pure
fpath+=($HOME/.oh-my-zsh/custom/plugins/pure)
autoload -U promptinit; promptinit
prompt pure

# Zsh completion settings
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# mise
# https://github.com/jdx/mise
eval "$(mise activate zsh)"

# fzf
# https://github.com/junegunn/fzf
eval "$(fzf --zsh)"	
export FZF_DEFAULT_OPTS='--layout=reverse'
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
