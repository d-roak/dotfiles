local map = vim.keymap.set

-- deleting must not clobber the yank register
map({ 'n', 'v' }, 'd', '"_d')
map({ 'n', 'v' }, 'D', '"_D')
map('x', 'p', '"_dP')

-- no arrow keys
for _, mode in ipairs({ 'n', 'v', 'i' }) do
  for _, key in ipairs({ '<Up>', '<Down>', '<Left>', '<Right>' }) do
    map(mode, key, '<nop>')
  end
end

-- pane navigation (<C-h/j/k/l>) is owned by vim-tmux-navigator

-- tabs
map('n', 'H', 'gT')
map('n', 'L', 'gt')

map('n', '<C-q>', '<C-w>q')
