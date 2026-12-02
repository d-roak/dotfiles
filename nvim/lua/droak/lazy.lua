local path = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(path) then
  local out = vim.fn.system({
    'git', 'clone', '--filter=blob:none', '--branch=stable', 'https://github.com/folke/lazy.nvim.git', path,
  })
  assert(vim.v.shell_error == 0, 'lazy.nvim clone failed: ' .. out)
end
vim.opt.rtp:prepend(path)

require('lazy').setup('droak.plugins', {
  change_detection = { notify = false },
})
