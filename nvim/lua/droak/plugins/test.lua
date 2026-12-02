return {
  {
    'nvim-neotest/neotest',
    dependencies = {
      'nvim-neotest/nvim-nio',
      'nvim-lua/plenary.nvim',
      'nvim-treesitter/nvim-treesitter',
      'marilari88/neotest-vitest',
      'nvim-neotest/neotest-python',
      'fredrikaverpil/neotest-golang',
      'rouge8/neotest-rust', -- needs cargo-nextest: cargo install cargo-nextest
    },
    keys = {
      { '<leader>tn', function() require('neotest').run.run() end, desc = 'Test nearest' },
      { '<leader>tf', function() require('neotest').run.run(vim.fn.expand('%')) end, desc = 'Test file' },
      { '<leader>tl', function() require('neotest').run.run_last() end, desc = 'Test last' },
      { '<leader>td', function() require('neotest').run.run({ strategy = 'dap' }) end, desc = 'Debug nearest test' },
      { '<leader>ts', function() require('neotest').summary.toggle() end, desc = 'Test summary' },
      { '<leader>to', function() require('neotest').output.open({ enter = true }) end, desc = 'Test output' },
      { '<leader>tO', function() require('neotest').output_panel.toggle() end, desc = 'Test output panel' },
      { '<leader>tx', function() require('neotest').run.stop() end, desc = 'Stop test' },
    },
    config = function()
      require('neotest').setup({
        adapters = {
          require('neotest-vitest'),
          require('neotest-python'),
          require('neotest-golang'),
          require('neotest-rust'),
        },
      })
    end,
  },
}
