# bash on machines where the repo is installed. Foreign hosts get shell/core.sh through `dssh` instead.
[ -z "${PS1:-}" ] && return

_src="${BASH_SOURCE[0]}"
[ -L "$_src" ] && _src="$(readlink "$_src")"
DOT="$(cd "$(dirname "$_src")" && pwd)"
export DOT DOT_LOCAL=1
unset _src

. "$DOT/shell/core.sh"
. "$DOT/shell/local.sh"

have dircolors && eval "$(dircolors -b "$DOT/shell/dircolors")"
have starship && export STARSHIP_CONFIG="$DOT/shell/starship.toml" && eval "$(starship init bash)"

if [ -n "${HOMEBREW_PREFIX:-}" ] && [ -r "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh" ]; then
	. "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh"
elif [ -r /usr/share/bash-completion/bash_completion ]; then
	. /usr/share/bash-completion/bash_completion
fi
for _dir in /usr/share/fzf ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/opt/fzf/shell}; do
	[ -f "$_dir/key-bindings.bash" ] && . "$_dir/key-bindings.bash" && break
done
unset _dir
