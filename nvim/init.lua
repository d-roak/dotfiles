if vim.fn.has('nvim-0.11') == 0 then
  vim.notify('nvim >= 0.11 required for this config (have ' .. tostring(vim.version()) .. '); falling back to vim defaults', vim.log.levels.WARN)
  vim.cmd('source ' .. vim.fn.fnamemodify(vim.fn.resolve(vim.fn.stdpath('config')), ':h') .. '/shell/vimrc')
  return
end
vim.g.mapleader = ' '
require('droak.options')
require('droak.keymaps')
require('droak.lazy')
