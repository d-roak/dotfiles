# Resolve the repo from this file's real path, so the checkout can live anywhere (~/.dotfiles by default).
DOT="${${(%):-%N}:A:h}"
export DOT DOT_LOCAL=1

. "$DOT/shell/core.sh"
. "$DOT/shell/local.sh"

bindkey -v
bindkey -s ^f 'tmux-sessions\n'

export ZSH="$DOT/oh-my-zsh"
ZSH_THEME="oxide"
plugins=(git zsh-autosuggestions vi-mode)
[ -d "$ZSH/custom/plugins/zsh-autosuggestions" ] || plugins=(git vi-mode) # not cloned yet: run install.sh
[ -d "$HOME/.zsh/completions" ] && FPATH="$HOME/.zsh/completions:$FPATH"
source $ZSH/oh-my-zsh.sh   # runs compinit

have dircolors && eval "$(dircolors -b "$DOT/shell/dircolors")"
have starship && export STARSHIP_CONFIG="$DOT/shell/starship.toml" && eval "$(starship init zsh)"

# fzf: distro package on Linux, brew on macOS
for _dir in /usr/share/fzf ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/opt/fzf/shell}; do
	[ -f "$_dir/key-bindings.zsh" ] && source "$_dir/key-bindings.zsh" && source "$_dir/completion.zsh" && break
done
unset _dir

[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
[ -s "$HOME/.iterm2_shell_integration.zsh" ] && source "$HOME/.iterm2_shell_integration.zsh"
