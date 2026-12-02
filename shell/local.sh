# Machine-local toolchains and platform quirks. Only sourced from the repo's own zshrc/bashrc, never shipped by dssh.
# Every entry is guarded, so the same file is correct on the Mac, the Linux desktop and the servers.

for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
	[ -x "$_brew" ] && eval "$("$_brew" shellenv)" && break
done
unset _brew

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

if [ -n "${HOMEBREW_PREFIX:-}" ]; then
	export LIBRARY_PATH="${LIBRARY_PATH:+$LIBRARY_PATH:}$HOMEBREW_PREFIX/lib"
	export CPATH="${CPATH:+$CPATH:}$HOMEBREW_PREFIX/include"
fi

if [ "$DOT_OS" = mac ]; then
	export CHROME_EXECUTABLE="/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"
	export DOCKER_HOST="unix://$HOME/.colima/docker.sock"
	[ -n "${HOMEBREW_PREFIX:-}" ] && export GOROOT="$HOMEBREW_PREFIX/opt/go/libexec"
	prepend_path "/Library/Frameworks/Python.framework/Versions/3.10/bin"
	prepend_path "$HOME/Library/Python/3.13/bin"
	append_path "$HOME/Library/Android/sdk/emulator"
	[ -n "${HOMEBREW_PREFIX:-}" ] && append_path "$HOMEBREW_PREFIX/opt/llvm/bin"
	[ -n "${HOMEBREW_PREFIX:-}" ] && prepend_path "$HOMEBREW_PREFIX/share/google-cloud-sdk/bin"
	export PNPM_HOME="$HOME/Library/pnpm"
else
	[ -d /usr/lib/go ] && export GOROOT=/usr/lib/go
	export PNPM_HOME="$HOME/.local/share/pnpm"
fi
have sccache && export RUSTC_WRAPPER="$(command -v sccache)"

export OLLAMA_HOST=http://192.168.100.2:8080

[ -s "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

export GOPATH=$HOME/go
export GO111MODULE=on
alias gomobile='GO111MODULE=off gomobile'

export BUN_INSTALL="$HOME/.bun"
export NARGO_HOME="$HOME/.nargo"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$HOME/.deno/env" ] && . "$HOME/.deno/env"


for _d in \
	"$HOME/.foundry/bin" \
	"$HOME/.huff/bin" "$HOME/.risc0/bin" "$HOME/.antigravity/antigravity/bin" "$HOME/.bb" \
	"$HOME/.local/sqlpackage" "$NARGO_HOME/bin" "$GOPATH/bin" "${GOROOT:-/nonexistent}/bin" \
	"$HOME/.cargo/bin" "$HOME/dotfiles/scripts" "${DOT:-/nonexistent}/scripts" \
	"$PNPM_HOME" "$BUN_INSTALL/bin" "${ASDF_DATA_DIR:-$HOME/.asdf}/shims" "$HOME/.local/bin"; do
	prepend_path "$_d"
done
unset _d
export PATH

[ -x "$HOME/bin/gam7/gam" ] && alias gam="$HOME/bin/gam7/gam"

# fzf in the catppuccin macchiato palette (matches nvim and the iTerm profile)
export FZF_DEFAULT_OPTS="--color=bg+:#363a4f,bg:#24273a,spinner:#f4dbd6,hl:#ed8796 \
--color=fg:#cad3f5,header:#ed8796,info:#c6a0f6,pointer:#f4dbd6 \
--color=marker:#b7bdf8,fg+:#cad3f5,prompt:#c6a0f6,hl+:#ed8796,border:#6e738d"
