# Start the window manager
if [[ -z "$TMUX" && -z "$DISPLAY" && "$(tty)" == "/dev/tty1" ]]; then
        startx
fi

# If not running interactively, don't do anything
# For shell scripts, this causes return
# at failure point
[[ $- != *i* ]] && return

# append to the history file, don't overwrite it
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=10000

# Get git status
if [ -f /usr/share/git/git-prompt.sh ]; then
        source /usr/share/git/git-prompt.sh
fi

export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWUNTRACKEDFILES=1
export GIT_PS1_SHOWCOLORHINTS=1

# Prompt style
LASTEXIT=0
PROMPT_COMMAND='LASTEXIT=$?'
PS1='[ \w ]$(__git_ps1 "[ %s ]")[ $LASTEXIT ] '

# Cursor style
printf '\e]12;rgb:80/80/80\a'

# Enable autocomplete
shopt -s progcomp
# update the values of LINES and COLUMNS after each command
shopt -s checkwinsize
# Set vi mode
# set -o vi

# Aliases
alias ls='ls --color=auto'

# Exports
export PAGER='less'
export EDITOR='vim'

# Path
PATH=$PATH:/home/sub/.local/bin
