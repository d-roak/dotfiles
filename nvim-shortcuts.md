# nvim shortcuts

Leader is `Space`. Mouse is off. Arrow keys do nothing. Press `Space` and wait: which-key lists what is under it.
Sources: `nvim/lua/droak/keymaps.lua` and `plugins/*.lua`. Plugin defaults are marked.

## Editing

| keys | mode | does |
| --- | --- | --- |
| `d`, `D` | n, v | delete without touching the yank register |
| `p` | visual | replace selection, register kept |
| `H` / `L` | n | previous / next tab |
| `Ctrl-q` | n | close window |
| `s` / `S` | n, x, o / n, o | flash: jump to a label / to a treesitter node |
| `gc` | n, v | comment (built in) |
| `:Q` / `:Wq` | cmd | quit / write and quit all |
| `:Suw` | cmd | write a root-owned file through sudo |

`Ctrl-h/j/k/l` moves between nvim splits and tmux panes.

## Find (telescope)

| keys | does |
| --- | --- |
| `Space ff` | files |
| `Space fg` / `fw` | grep / grep word under cursor |
| `Space fb` / `fr` | buffers / recent files |
| `Space f/` | search in this buffer |
| `Space fs` / `fS` | symbols in file / in project |
| `Space fd` | diagnostics |
| `Space fR` / `fi` | LSP references / implementations |
| `Space fG` / `fB` | git status / branches |
| `Space fh` / `fk` / `fc` | help / keymaps / commands |

Inside the picker: `Ctrl-n/p` move, `Enter` open, `Ctrl-x` split, `Ctrl-v` vsplit, `Ctrl-q` send to quickfix.
Grep and file search need `rg` (ripgrep).

## File tree (nvim-tree)

| keys | does |
| --- | --- |
| `Space e` | toggle the tree on the current file |
| `Enter` / `l` | open |
| `h` | close folder |
| `L` / `Ctrl-t` | open in vsplit / tab |
| `a` / `d` / `r` | add (end with `/` for a folder) / delete / rename |
| `c` / `x` / `p` | copy / cut / paste |
| `H` | toggle dotfiles |
| `Space ff` / `fg` | find files / grep inside the folder under the cursor |
| `?` | all keys |

Git status colours names, diagnostics show on files and folders, unsaved files are marked.
Hidden always: `.git`, `node_modules`, `.DS_Store`, `__pycache__`, `target`.

## Code (LSP)

Servers: rust_analyzer, ruff + basedpyright (python), ts_ls, gopls, lua_ls, bashls, jsonls, yamlls, marksman.
Format runs on save: prettier, stylua and ruff through conform, rust and go through their server.
Go imports are organized on save.

| keys | does |
| --- | --- |
| `K` | hover |
| `gd` / `gD` / `gy` | definition / declaration / type definition |
| `grr` / `gri` | references / implementation (built in) |
| `grn` / `gra` | rename / code action (built in) |
| `gO` | document symbols (built in) |
| `Space cf` | format now (visual: selection) |
| `Space cd` | line diagnostics float |
| `]d` / `[d` | next / previous diagnostic (built in) |
| `Ctrl-s` | signature help, insert mode (built in) |

## Diagnostics panels (trouble)

| keys | does |
| --- | --- |
| `Space xx` / `xb` | diagnostics for project / this buffer |
| `Space xs` | symbols outline |
| `Space xl` | LSP definitions and references |
| `Space xq` | quickfix list |

## Completion (nvim-cmp, insert)

`Ctrl-Space` open, `Ctrl-n/p` next/previous, `Enter` confirm, `Ctrl-e` close, `Ctrl-d/f` scroll docs.
Brackets and quotes close themselves (nvim-autopairs).

## Git

| keys | does |
| --- | --- |
| `]c` / `[c` | next / previous hunk |
| `Space gs` / `gr` | stage / reset hunk (visual: selected lines) |
| `Space gS` / `gR` | stage / reset buffer |
| `Space gp` | preview hunk |
| `Space gb` | toggle inline blame |
| `Space gd` / `gD` | diff against index / against `~` |
| `Space gt` | toggle deleted lines |
| `ih` | hunk text object |
| `Space gv` | diffview: working tree (`Space gq` closes) |
| `Space gh` / `gH` | history of this file / of the branch |
| `:Git ...` | fugitive |

## Debug (nvim-dap)

| keys | does |
| --- | --- |
| `Space db` / `dB` | breakpoint / conditional breakpoint |
| `Space dc` | start or continue |
| `Space di` / `do` / `dO` | step into / over / out |
| `Space dr` / `dl` | REPL / run last |
| `Space du` | toggle debug UI (opens by itself on start) |
| `Space de` | evaluate expression or selection |
| `Space dx` | terminate |

Go uses delve, python debugpy, rust codelldb (it asks for the binary path). All three come from Mason.

## Tests (neotest)

| keys | does |
| --- | --- |
| `Space tn` / `tf` | nearest test / whole file |
| `Space tl` | run last |
| `Space td` | debug nearest test |
| `Space ts` | summary tree |
| `Space to` / `tO` | output / output panel |
| `Space tx` | stop |

Adapters: vitest, pytest, go test, cargo (needs `cargo install cargo-nextest`).

## Search and replace, sessions

| keys | does |
| --- | --- |
| `Space sr` | project-wide search and replace (grug-far); visual: use the selection |
| `Space qs` / `ql` | restore session for this directory / the last one |
| `Space qd` | do not save this session |

## Surround (vim-surround)

`ysiw"` wrap word, `cs"'` change `"` to `'`, `ds"` delete, `S"` wrap selection.

## Plugin commands

`:Lazy` plugins, `:Mason` language servers and tools, `:ConformInfo` formatters, `:checkhealth vim.lsp` attached servers.
