#!/bin/sh
# One-line install (macOS, Linux server):
#   curl -LsSf https://raw.githubusercontent.com/d-roak/dotfiles/main/install.sh | sh
# With options:
#   curl -LsSf https://raw.githubusercontent.com/d-roak/dotfiles/main/install.sh | sh -s -- --packages
#
# Flags
#   --packages                     install missing tools with the system package manager (uses sudo on Linux)
#   --dir PATH                     where to clone when run through curl (default: ~/.dotfiles)
#
# Safe to re-run. An existing real file is moved to <name>.bak once; it is never overwritten.
# Hosts we only visit are not installed to: use `dssh host` for those.
set -eu

REPO_URL="https://github.com/d-roak/dotfiles"
PACKAGES=0
DIR="${DOTFILES_DIR:-$HOME/.dotfiles}"

while [ $# -gt 0 ]; do
	case $1 in
		--packages) PACKAGES=1; shift ;;
		--dir) DIR="${2:?--dir needs a path}"; shift 2 ;;
		-h | --help) sed -n '2,13p' "$0" 2>/dev/null || true; exit 0 ;;
		*) echo "unknown option: $1 (allowed: --packages, --dir)" >&2; exit 2 ;;
	esac
done

say() { printf '%s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

# --- stage 1: get the repo (only when piped from curl) ------------------------------------------
self_dir=""
if [ -f "$0" ]; then
	_d="$(cd "$(dirname "$0")" && pwd)"
	[ -d "$_d/shell" ] && self_dir="$_d"
fi

if [ -n "$self_dir" ]; then
	DOT="$self_dir"
else
	if have git; then
		if [ -d "$DIR/.git" ]; then
			say "updating $DIR"
			git -C "$DIR" pull --ff-only
		else
			[ ! -e "$DIR" ] || { say "refusing: $DIR exists and is not a checkout" >&2; exit 1; }
			git clone --depth 1 "$REPO_URL" "$DIR"
		fi
	else
		have curl && have tar || { say "need git, or curl and tar" >&2; exit 1; }
		say "git not found: downloading a tarball (no updates; install git and re-run to get a checkout)"
		mkdir -p "$DIR"
		curl -LsSf "$REPO_URL/archive/refs/heads/main.tar.gz" | tar -xz --strip-components=1 -C "$DIR"
	fi
	DOT="$DIR"
fi

say "repo: $DOT"

# --- packages -----------------------------------------------------------------------------------
# tool name -> package name is the same everywhere except neovim (binary: nvim)
missing=""
for t in zsh git tmux nvim starship fzf eza bat rg; do have "$t" || missing="$missing $t"; done

if [ -n "$missing" ]; then
	if [ "$PACKAGES" -eq 1 ]; then
		pkgs=$(printf '%s' "$missing" | sed 's/nvim/neovim/; s/starship//; s/ rg/ ripgrep/')
		if have brew; then brew install $pkgs
		elif have apt-get; then sudo apt-get update && sudo apt-get install -y $pkgs
		elif have dnf; then sudo dnf install -y $pkgs
		elif have pacman; then sudo pacman -S --needed --noconfirm $pkgs
		else say "no known package manager; install manually:$missing" >&2
		fi
		# starship is not in most distro repos; its installer needs no root
		if ! have starship && have curl; then
			mkdir -p "$HOME/.local/bin"
			curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
		fi
	else
		say "missing tools:$missing"
		say "install them, or re-run with --packages"
	fi
fi
if have nvim && ! nvim --version | head -1 | grep -qE 'v0\.(1[1-9]|[2-9][0-9])|v[1-9]'; then
	say "warning: nvim is older than 0.11; the config falls back to shell/vimrc. Apt's neovim is usually too old: use brew or a release tarball."
fi

# --- links --------------------------------------------------------------------------------------
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$CONF" "$HOME/.local/bin"

link() { # link SRC(relative to repo) DEST
	src="$DOT/$1"
	dest="$2"
	[ -e "$src" ] || { say "missing source: $src" >&2; exit 1; }
	if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
		say "ok      $dest"
		return
	fi
	if [ -e "$dest" ] || [ -L "$dest" ]; then
		[ ! -e "$dest.bak" ] || { say "refusing: $dest.bak already exists" >&2; exit 1; }
		mv "$dest" "$dest.bak"
		say "backup  $dest.bak"
	fi
	mkdir -p "$(dirname "$dest")"
	ln -s "$src" "$dest"
	say "linked  $dest"
}

link zshrc "$HOME/.zshrc"
link bashrc "$HOME/.bashrc"
link shell/vimrc "$HOME/.vimrc"
link nvim "$CONF/nvim"
link tmux "$CONF/tmux"
link bin/dssh "$HOME/.local/bin/dssh"
# iTerm2 picks dynamic profiles up from this folder; set "Catppuccin Macchiato" as default in iTerm once
[ "$(uname -s)" = Darwin ] && link mac/iterm2-catppuccin-macchiato.json \
	"$HOME/Library/Application Support/iTerm2/DynamicProfiles/catppuccin-macchiato.json"


# --- plugins (pinned; not vendored, so a fresh clone is small) -------------------------------------
clone_at() { # clone_at URL DEST REF
	if [ -d "$2/.git" ]; then
		say "ok      $2"
		return
	fi
	have git || { say "skip $2: git missing" >&2; return; }
	git clone --quiet "$1" "$2" && git -C "$2" checkout --quiet "$3"
	say "cloned  $2 @ $3"
}
clone_at https://github.com/zsh-users/zsh-autosuggestions "$DOT/oh-my-zsh/custom/plugins/zsh-autosuggestions" v0.7.1
clone_at https://github.com/tmux-plugins/tpm "$DOT/tmux/plugins/tpm" 99469c4a9b1ccf77fade25842dc7bafbc8ce9946
if [ -x "$DOT/tmux/plugins/tpm/bin/install_plugins" ] && have tmux; then
	# tpm reads the plugin list from the linked tmux.conf
	TMUX_PLUGIN_MANAGER_PATH="$DOT/tmux/plugins/" "$DOT/tmux/plugins/tpm/bin/install_plugins" >/dev/null 2>&1 \
		|| say "tpm could not install tmux plugins; press prefix + I inside tmux"
fi

# nvim plugins (lazy.nvim bootstraps itself on first start; do it now so the first launch is instant)
if have nvim && nvim --version | head -1 | grep -qE 'v0\.(1[1-9]|[2-9][0-9])|v[1-9]'; then
	nvim --headless "+Lazy! sync" +qa >/dev/null 2>&1 || say "nvim plugin sync failed; open nvim to retry"
fi

say ""
say "done. Open a new shell."
case ${SHELL:-} in */zsh) ;; *) have zsh && say "default shell is not zsh: chsh -s \"\$(command -v zsh)\"" ;; esac
say "foreign hosts: dssh user@host   (needs ~/.local/bin on PATH)"
