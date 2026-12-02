return {
  {
    'nvim-telescope/telescope.nvim',
    branch = '0.1.x',
    cmd = 'Telescope',
    dependencies = {
      'nvim-lua/plenary.nvim',
      -- native sorter; needs `make`, skipped on hosts without it
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make', cond = vim.fn.executable('make') == 1 },
    },
    keys = {
      { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Files' },
      { '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Grep' },
      { '<leader>fw', '<cmd>Telescope grep_string<cr>', desc = 'Grep word under cursor' },
      { '<leader>fb', '<cmd>Telescope buffers sort_mru=true<cr>', desc = 'Buffers' },
      { '<leader>fr', '<cmd>Telescope oldfiles<cr>', desc = 'Recent files' },
      { '<leader>f/', '<cmd>Telescope current_buffer_fuzzy_find<cr>', desc = 'Search in buffer' },
      { '<leader>fh', '<cmd>Telescope help_tags<cr>', desc = 'Help' },
      { '<leader>fk', '<cmd>Telescope keymaps<cr>', desc = 'Keymaps' },
      { '<leader>fc', '<cmd>Telescope commands<cr>', desc = 'Commands' },
      { '<leader>fs', '<cmd>Telescope lsp_document_symbols<cr>', desc = 'Symbols (file)' },
      { '<leader>fS', '<cmd>Telescope lsp_dynamic_workspace_symbols<cr>', desc = 'Symbols (project)' },
      { '<leader>fd', '<cmd>Telescope diagnostics<cr>', desc = 'Diagnostics' },
      { '<leader>fR', '<cmd>Telescope lsp_references<cr>', desc = 'References' },
      { '<leader>fi', '<cmd>Telescope lsp_implementations<cr>', desc = 'Implementations' },
      { '<leader>fG', '<cmd>Telescope git_status<cr>', desc = 'Git status' },
      { '<leader>fB', '<cmd>Telescope git_branches<cr>', desc = 'Git branches' },
    },
    config = function()
      local telescope = require('telescope')
      local find_command
      if vim.fn.executable('rg') == 1 then
        find_command = { 'rg', '--files', '--hidden', '-g', '!.git' }
      end
      telescope.setup({
        defaults = {
          file_ignore_patterns = { '^node_modules/', '%.DS_Store$' },
          vimgrep_arguments = {
            'rg', '--color=never', '--no-heading', '--with-filename', '--line-number', '--column',
            '--smart-case', '--hidden', '-g', '!.git',
          },
        },
        pickers = { find_files = { find_command = find_command } },
      })
      pcall(telescope.load_extension, 'fzf')
    end,
  },
}
