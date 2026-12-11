__bash_git_prompt() {
    local branch status line color=36 staged=0 unstaged=0 git_dir action=
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null) ||
        branch=$(git rev-parse --short HEAD 2>/dev/null) || return 0
    status=$(git --no-optional-locks status --porcelain 2>/dev/null) || return 0
    while IFS= read -r line; do
        [[ -z $line ]] && continue
        if [[ $line == '??'* ]]; then
            unstaged=1
        else
            [[ ${line:0:1} != ' ' ]] && staged=1
            [[ ${line:1:1} != ' ' ]] && unstaged=1
        fi
    done <<< "$status"
    (( staged )) && color=32
    (( unstaged )) && color=31

    git_dir=$(git rev-parse --git-dir 2>/dev/null) || return 0
    if [[ -d $git_dir/rebase-merge || -d $git_dir/rebase-apply ]]; then
        action=' rebase'
    elif [[ -f $git_dir/MERGE_HEAD ]]; then
        action=' merge'
    elif [[ -f $git_dir/CHERRY_PICK_HEAD ]]; then
        action=' cherry-pick'
    elif [[ -f $git_dir/REVERT_HEAD ]]; then
        action=' revert'
    elif [[ -f $git_dir/BISECT_LOG ]]; then
        action=' bisect'
    fi
    # Readline markers keep ANSI colors out of the prompt's visible width.
    printf ' \001\033[%sm\002(%s)\001\033[0m\002%s' "$color" "$branch" "$action"
}

if (( EUID == 0 )); then
    PS1='\[\e[31m\]\u\[\e[0m\]'
else
    PS1='\[\e[32m\]\u\[\e[0m\]'
fi
PS1+=':[\W]$(__bash_git_prompt) \$ '

export PATH="$HOME/.local/bin:$PATH"
export VISUAL="vi"
export EDITOR="vi"
export DISABLE_TELEMETRY=1
export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34:st=01;34"

# Unlimited command history
HISTSIZE=-1
HISTFILESIZE=-1

# Ignore commands starting with a space and remove duplicates
HISTCONTROL=ignoreboth:erasedups

# Exclude frequently used, low-value commands from history
HISTIGNORE='vi:vi *:vim:vim *:cd:cd *:ls:ls *:ll:ll *:la:pwd:clear:exit:history:history *:rm:rm *'

# Append history instead of overwriting it
shopt -s histappend

# Include timestamps in history output
HISTTIMEFORMAT='%F %T  '

# Disable software flow control to enable Ctrl+S history search
[[ -t 0 ]] && stty -ixon

# mise
# https://github.com/jdx/mise
if command -v mise >/dev/null 2>&1; then eval "$(command mise activate bash)"; fi

# worktrunk
# https://github.com/max-sixty/worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init bash)"; fi
