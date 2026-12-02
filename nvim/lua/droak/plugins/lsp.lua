-- allowlist: nvim-lspconfig server name -> overrides. Anything not listed here is never enabled.
local servers = {
  rust_analyzer = {},
  ruff = {},
  basedpyright = {},
  ts_ls = {},
  gopls = { settings = { gopls = { analyses = { unusedparams = true }, staticcheck = true } } },
  lua_ls = {
    settings = {
      Lua = {
        runtime = { version = 'LuaJIT' },
        diagnostics = { globals = { 'vim' } },
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
      },
    },
  },
  bashls = {},
  jsonls = {},
  yamlls = {},
  marksman = {},
}

-- mason package names (differ from the lspconfig names above)
local mason_tools = {
  'rust-analyzer', 'ruff', 'basedpyright', 'typescript-language-server', 'gopls', 'lua-language-server',
  'bash-language-server', 'json-lsp', 'yaml-language-server', 'marksman',
  'stylua', 'prettier', -- formatters
  'codelldb', 'delve', 'debugpy', -- debug adapters
}

return {
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'mason-org/mason.nvim', 'WhoIsSethDaniel/mason-tool-installer.nvim', 'hrsh7th/cmp-nvim-lsp' },
    config = function()
      require('mason').setup()
      -- installs missing tools in the background; packages that need npm/cargo fail loudly if it is absent
      require('mason-tool-installer').setup({ ensure_installed = mason_tools })

      vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })
      for name, cfg in pairs(servers) do
        vim.lsp.config(name, cfg)
      end
      vim.lsp.enable(vim.tbl_keys(servers))

      vim.diagnostic.config({
        severity_sort = true,
        float = { border = 'rounded', source = true },
        virtual_text = { spacing = 2, source = 'if_many' },
        underline = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = vim.fn.nr2char(0xF015A),
            [vim.diagnostic.severity.WARN] = vim.fn.nr2char(0xF002A),
            [vim.diagnostic.severity.INFO] = vim.fn.nr2char(0xF02FD),
            [vim.diagnostic.severity.HINT] = vim.fn.nr2char(0xF0335),
          },
        },
      })

      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local function map(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { buffer = args.buf, desc = desc }) end
          map('gd', vim.lsp.buf.definition, 'Go to definition')
          map('gD', vim.lsp.buf.declaration, 'Go to declaration')
          map('gy', vim.lsp.buf.type_definition, 'Go to type definition')
          map('<leader>cd', vim.diagnostic.open_float, 'Line diagnostics')
          map('<leader>cl', '<cmd>LspInfo<cr>', 'LSP info')
          -- ruff is a linter/formatter; hover comes from basedpyright
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == 'ruff' then client.server_capabilities.hoverProvider = false end
        end,
      })

      vim.api.nvim_create_autocmd('BufWritePre', {
        pattern = '*.go',
        callback = function()
          vim.lsp.buf.code_action({ context = { only = { 'source.organizeImports' }, diagnostics = {} }, apply = true })
        end,
      })
    end,
  },
  {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    cmd = 'ConformInfo',
    keys = {
      { '<leader>cf', function() require('conform').format({ async = true, lsp_format = 'fallback' }) end, mode = { 'n', 'v' }, desc = 'Format' },
    },
    opts = {
      formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'ruff_format', 'ruff_organize_imports' },
        javascript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescript = { 'prettier' },
        typescriptreact = { 'prettier' },
        json = { 'prettier' },
        yaml = { 'prettier' },
        css = { 'prettier' },
        html = { 'prettier' },
        markdown = { 'prettier' },
      },
      -- rust, go and anything else: the language server formats
      format_on_save = { timeout_ms = 1500, lsp_format = 'fallback' },
    },
  },
  {
    'hrsh7th/nvim-cmp',
    dependencies = { 'hrsh7th/cmp-nvim-lsp', 'hrsh7th/cmp-buffer', 'L3MON4D3/LuaSnip', 'saadparwaiz1/cmp_luasnip', 'onsails/lspkind-nvim' },
    config = function()
      local cmp = require('cmp')
      cmp.setup({
        snippet = { expand = function(args) require('luasnip').lsp_expand(args.body) end },
        window = { completion = cmp.config.window.bordered(), documentation = cmp.config.window.bordered() },
        mapping = cmp.mapping.preset.insert({
          ['<C-d>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.close(),
          ['<CR>'] = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true }),
        }),
        sources = {
          { name = 'nvim_lsp', max_item_count = 10 },
          { name = 'luasnip', max_item_count = 10 },
          { name = 'buffer', max_item_count = 10 },
        },
        formatting = { format = require('lspkind').cmp_format({ mode = 'symbol_text', preset = 'default', maxwidth = 50, ellipsis_char = '…' }) },
        completion = { keyword_length = 1 },
      })
    end,
  },
}
