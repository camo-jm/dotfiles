PS1='\n| \[\e[94m\]\u\[\e[0m\]@\[\e[94m\]\h\[\e[0m\] \[\e[92m\]\w\n\[\e[0m\]| >_ '

alias ....='cd ../../..'
alias ...='cd ../..'
alias ..='cd ..'
alias grep='grep --color=auto'
alias l='eza -l --color=always --group-directories-first --icons'
alias v='nvim'
alias wget='wget -c'
alias fetch='fastfetch --file-raw ~/dotfiles/fastfetch/.config/fastfetch/lucario'
alias ai='llama-server --models-dir ./aiModels --models-max 1 --sleep-idle-seconds 300 --host 0.0.0.0 --port 11434 -ngl 99 -c 8192 -np 1 -fa on -ctk q8_0 -ctv q8_0 -cram 512 -ctxcp 4 -lzm on --no-mmproj --poll 0 --threads-http 2 -rea off --jinja --n-gpu-layers -1'
alias assistant='llama-server -m ./gemma-4-E4B-it-Q4_K_M.gguf --models-max 1 --sleep-idle-seconds 300 --host 0.0.0.0 --port 11434 -ngl 99 -c 8192 -np 1 -fa on -ctk q8_0 -ctv q8_0 -cram 512 -ctxcp 4 -lzm on --no-mmproj --poll 0 --threads-http 2 -rea off --jinja --n-gpu-layers -1'
alias todo='tuxedo ~/Media/Documents/todo.txt'
alias f='fuck'

HISTSIZE=10000
SAVEHIST=20000
HISTTIMEFORMAT='%F %T '
HISTFILE=~/.zsh_history
HISTIGNORE="ls:eza:cd:pwd:exit:l"
export HISTCONTROL=ignoreboth:erasedups
HISTCONTROL=erasedups
HISTCONTROL=ignoredups
HISTCONTROL=ignorespace
history -a; history -n via PROMPT_COMMAND
set -o noclobber
shopt -s histappend
PROMPT_COMMAND="history -a; history -n${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

export BROWSER="librewolf"
export EDITOR="nvim"
export LESS="-FRX"
export PAGER="less"
export PATH="$HOME/bin:$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
export TERM="foot"
export __GL_THREADED_OPTIMIZATIONS=0

eval "$(thefuck --alias)"

function lf()
{
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

function sc()
{
  local name=$1
  shift
  command sh ~/dotfiles/scripts/ "$name" "$@"
}
# [[ $- == *i* ]] && source /usr/share/blesh/ble.sh
