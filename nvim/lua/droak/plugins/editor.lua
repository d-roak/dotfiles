return {
  {
    'nvim-treesitter/nvim-treesitter',
    -- master is the branch that ships nvim-treesitter.configs and needs no tree-sitter CLI
    branch = 'master',
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter.configs').setup({
        ensure_installed = {
          'vim', 'vimdoc', 'lua', 'solidity', 'javascript', 'typescript', 'tsx',
          'python', 'rust', 'go', 'gomod', 'json', 'html', 'css',
          'markdown', 'markdown_inline', 'yaml', 'toml', 'bash', 'regex',
        },
        highlight = { enable = true, additional_vim_regex_highlighting = false },
      })
    end,
  },
  { 'tomlion/vim-solidity' },
}
