# dotfiles

macOS and Linux servers, plus the same shell on hosts that are not ours. (Linux desktop configs were removed; add them back when needed.)

## Install

    curl -LsSf https://raw.githubusercontent.com/d-roak/dotfiles/main/install.sh | sh

Clones to `~/.dotfiles`, links everything, clones the pinned plugins. Re-run it to update.
Flags (`sh -s -- ...`): `--packages` installs missing tools (brew/apt/dnf/pacman, sudo on Linux),
`--dir PATH` changes the clone location. Existing files are moved to `*.bak`, never overwritten.

## Hosts we only log into

    dssh user@host        # takes any ssh options

Sends `shell/core.sh` and `shell/vimrc` inside the ssh command and starts bash with them
(prompt, aliases, vi mode, vim settings). Nothing is written to the remote disk or its history.
The host's own `/etc/profile`, `~/.profile` and `~/.bashrc` load first, ours override. Needs bash there.

## Layout

| path | what |
| --- | --- |
| `shell/core.sh` | portable aliases, editor, prompt, vi mode. Shipped by `dssh`, so no repo paths in it |
| `shell/local.sh` | toolchains and OS quirks for machines with the repo installed |
| `shell/vimrc` | plain vim config, also the fallback when nvim is older than 0.11 |
| `zshrc`, `bashrc` | load core, local, then oh-my-zsh/starship/fzf |
| `nvim/` | Lua config, lazy.nvim (`lua/droak/plugins/`). Needs nvim 0.11+ |
| `tmux/` | needs tmux 3.2+. Per-machine layouts go in untracked `tmux/local.conf` |
| `scripts/`, `bin/` | helpers on PATH |
