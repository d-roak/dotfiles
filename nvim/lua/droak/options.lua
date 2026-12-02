local o = vim.opt

o.encoding = 'utf-8'
o.number = true
o.relativenumber = true
o.tabstop = 4
o.softtabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.foldmethod = 'indent'
o.foldlevel = 99
o.mouse = ''
o.termguicolors = true
o.cursorline = true
o.signcolumn = 'yes'
o.scrolloff = 8
o.sidescrolloff = 8
o.splitright = true
o.splitbelow = true
o.undofile = true
o.updatetime = 250
o.timeoutlen = 400
o.showmode = false -- lualine shows it
o.laststatus = 3 -- one global statusline
o.pumheight = 12
o.winborder = 'rounded' -- nvim 0.11: borders on every float (hover, signature, diagnostics)
o.ignorecase = true
o.smartcase = true
o.inccommand = 'split'
o.emoji = true -- treat emoji as double width, matches iTerm's Unicode 9 setting
o.list = true
o.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
o.fillchars = { fold = ' ', foldopen = '▾', foldclose = '▸', diff = '╱' }
-- macOS has one system clipboard; Linux needs the + register (X11/Wayland)
o.clipboard = vim.fn.has('mac') == 1 and 'unnamed' or 'unnamedplus'

local group = vim.api.nvim_create_augroup('droak_options', { clear = true })

-- per-language indentation
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = { 'html', 'css', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'json', 'lua' },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 0
  end,
})
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = 'python',
  callback = function()
    vim.opt_local.textwidth = 79
    vim.opt_local.fileformat = 'unix'
  end,
})

-- hide the tmux status bar while nvim is open, restore on exit
if vim.env.TMUX then
  vim.api.nvim_create_autocmd('VimEnter', { group = group, command = 'silent !tmux set status off' })
  vim.api.nvim_create_autocmd('VimLeave', { group = group, command = 'silent !tmux set status on' })
end

vim.api.nvim_create_user_command('Q', 'qa', {})
vim.api.nvim_create_user_command('Wq', 'wqa', {})
vim.api.nvim_create_user_command('Suw', 'w !sudo tee %', {})
