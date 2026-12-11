# Color-coded git branch for zsh prompt
# https://gist.github.com/chrisnolet/d3582cd63eb3d7b4fcb4d5975fd91d04
autoload -Uz compinit && compinit
autoload -Uz add-zsh-hook
autoload -Uz vcs_info

add-zsh-hook precmd vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' formats " %F{cyan}%c%u(%b)%f"
zstyle ':vcs_info:*' actionformats " %F{cyan}%c%u(%b)%f %a"
zstyle ':vcs_info:*' stagedstr "%F{green}"
zstyle ':vcs_info:*' unstagedstr "%F{red}"
zstyle ':vcs_info:*' check-for-changes true

zstyle ':vcs_info:git*+set-message:*' hooks git-untracked

+vi-git-untracked() {
  if git --no-optional-locks status --porcelain 2> /dev/null | grep -q "^??"; then
    hook_com[staged]+="%F{red}"
  fi
}

setopt PROMPT_SUBST
export PROMPT='%(#.%F{red}.%F{green})%n%f:[%1~]$vcs_info_msg_0_ %# '
export CLICOLOR=1

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

export PATH="$HOME/.local/bin:$PATH"
export VISUAL="vi"
export EDITOR="vi"
export DISABLE_TELEMETRY=1
export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34:st=01;34"

# Large history capacity
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$HOME/.zsh_history"

# Ignore commands starting with a space
setopt HIST_IGNORE_SPACE

# Remove older duplicate history entries
setopt HIST_IGNORE_ALL_DUPS

# Skip duplicate entries during history search
setopt HIST_FIND_NO_DUPS

# Remove duplicate entries when saving history
setopt HIST_SAVE_NO_DUPS

# Expire duplicate entries first
setopt HIST_EXPIRE_DUPS_FIRST

# Share history across terminal sessions
setopt SHARE_HISTORY

# Store timestamps and command duration
setopt EXTENDED_HISTORY

# Exclude frequently used, low-value commands
HISTORY_IGNORE='(vi|vi *|vim|vim *|cd|cd *|ls|ls *|ll|ll *|la|pwd|clear|exit|history|history *|rm|rm *)'

# Disable software flow control
[[ -t 0 ]] && stty -ixon

# Enable incremental history search
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward

# mise
# https://github.com/jdx/mise
if command -v mise >/dev/null 2>&1; then eval "$(command mise activate zsh)"; fi

# worktrunk
# https://github.com/max-sixty/worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
