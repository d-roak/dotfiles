return {
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      preset = 'helix', -- compact floating panel instead of the full-width bottom strip
      delay = 300,
      win = { border = 'rounded', padding = { 1, 2 } },
      icons = { mappings = false, keys = { Space = 'Space', Esc = 'Esc', CR = 'Enter', Tab = 'Tab', BS = 'Bksp' }, separator = '\u{2192}', group = '+' }, -- mapping icons are random per key; group names say enough
      spec = {
        { '<leader>f', group = 'find' },
        { '<leader>g', group = 'git' },
        { '<leader>d', group = 'debug' },
        { '<leader>t', group = 'test' },
        { '<leader>x', group = 'diagnostics' },
        { '<leader>c', group = 'code' },
        { '<leader>s', group = 'search/replace' },
        { '<leader>q', group = 'session' },
      },
    },
  },
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = function()
      require('nvim-autopairs').setup({ check_ts = true })
      local ok, cmp = pcall(require, 'cmp')
      if ok then
        cmp.event:on('confirm_done', require('nvim-autopairs.completion.cmp').on_confirm_done())
      end
    end,
  },
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (project)' },
      { '<leader>xb', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Diagnostics (buffer)' },
      { '<leader>xs', '<cmd>Trouble symbols toggle focus=false<cr>', desc = 'Symbols outline' },
      { '<leader>xl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP defs/refs' },
      { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix' },
    },
  },
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {},
    keys = {
      { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash jump' },
      { 'S', mode = { 'n', 'o' }, function() require('flash').treesitter() end, desc = 'Flash treesitter' },
    },
  },
  {
    'MagicDuck/grug-far.nvim',
    cmd = 'GrugFar',
    opts = {},
    keys = {
      { '<leader>sr', function() require('grug-far').open() end, desc = 'Search and replace (project)' },
      { '<leader>sr', mode = 'x', function() require('grug-far').with_visual_selection() end, desc = 'Replace selection' },
    },
  },
  {
    'folke/persistence.nvim',
    event = 'BufReadPre',
    opts = {},
    keys = {
      { '<leader>qs', function() require('persistence').load() end, desc = 'Restore session (cwd)' },
      { '<leader>ql', function() require('persistence').load({ last = true }) end, desc = 'Restore last session' },
      { '<leader>qd', function() require('persistence').stop() end, desc = 'Do not save this session' },
    },
  },
  { 'nvim-treesitter/nvim-treesitter-context', event = 'BufReadPost', opts = { max_lines = 3 } },
  { 'lukas-reineke/indent-blankline.nvim', main = 'ibl', event = 'BufReadPost', opts = { scope = { enabled = false } } },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = 'markdown',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    opts = {},
  },
}
