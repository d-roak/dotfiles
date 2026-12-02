# Portable shell core. Must work as sourced by bash 3.2+ and zsh, with no dependency on the dotfiles repo:
# `dssh` ships this file (plus shell/vimrc) to hosts we do not own, so keep it self-contained and silent.

case "$(uname -s)" in
	Darwin) DOT_OS=mac ;;
	Linux) DOT_OS=linux ;;
	*) DOT_OS=other ;;
esac
export DOT_OS

have() { command -v "$1" >/dev/null 2>&1; }
prepend_path() { [ -d "$1" ] && case ":$PATH:" in *":$1:"*) ;; *) PATH="$1:$PATH" ;; esac; }
append_path() { [ -d "$1" ] && case ":$PATH:" in *":$1:"*) ;; *) PATH="$PATH:$1" ;; esac; }

prepend_path "$HOME/.local/bin"
export PATH

# editor: first one installed wins
for _e in nvim vim vi; do
	have "$_e" && export EDITOR="$_e" VISUAL="$_e" && break
done
unset _e

export LESS="-R -F -X"
export PAGER="${PAGER:-less}"

# --- aliases (each guarded: a missing tool must never shadow a working builtin) -----------------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias c='cd'
alias :q='exit'
have nvim && alias v='nvim' || { have vim && alias v='vim'; }

if have eza; then _ls=eza; elif have exa; then _ls=exa; fi
if [ -n "${_ls:-}" ]; then
	alias ls="$_ls"
	alias ll="$_ls -lah"
	alias l="$_ls -lha"
	alias tree="$_ls --tree"
elif ls --color=auto -d . >/dev/null 2>&1; then
	alias ls='ls --color=auto'
	alias ll='ls -lah'
	alias l='ls -lAh'
else
	alias ls='ls -G'
	alias ll='ls -lah'
	alias l='ls -lAh'
fi
unset _ls

have bat && alias cat='bat'
alias grep='grep --color=auto'

# local machines only: remote hosts are not ours to suspend or update
if [ -z "${SSH_CONNECTION:-}" ] || [ -n "${DOT_LOCAL:-}" ]; then
	have systemctl && alias hibernate='systemctl hibernate' && alias suspend='systemctl suspend'
	have yay && alias update='yay -Syu --aur --noconfirm'
fi

# --- interactive only ---------------------------------------------------------------------------
case $- in *i*) ;; *) return 0 2>/dev/null || true ;; esac

if [ -n "${BASH_VERSION:-}" ]; then
	set -o vi
	shopt -s histappend checkwinsize
	HISTCONTROL=ignoreboth
	HISTSIZE=10000
	HISTFILESIZE=20000
	bind 'set show-mode-in-prompt off' 2>/dev/null

	# plain prompt, used when starship is not installed (always the case on foreign hosts)
	__dot_git_branch() { git symbolic-ref --short HEAD 2>/dev/null | sed 's/.*/ (&)/'; }
	if [ -n "${SSH_CONNECTION:-}" ]; then _host='\[\e[1;35m\]\u@\h\[\e[0m\]'; else _host='\[\e[1;32m\]\u@\h\[\e[0m\]'; fi
	PS1="${_host}:\[\e[1;34m\]\w\[\e[0m\]\[\e[33m\]\$(__dot_git_branch)\[\e[0m\]\n\\$ "
	unset _host
fi
