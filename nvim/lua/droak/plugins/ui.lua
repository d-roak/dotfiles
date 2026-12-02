-- Glyphs are written as \u{...} escapes: private-use Nerd Font codepoints do not survive copy/paste or editors that strip them.
local icons = {
  git = {
    unstaged = '\u{f444}', -- dot
    staged = '\u{f00c}', -- check
    unmerged = '\u{e727}', -- merge
    renamed = '\u{f061}', -- arrow
    untracked = '\u{f067}', -- plus
    deleted = '\u{f00d}', -- cross
    ignored = '\u{25cc}',
  },
  diag = { error = '\u{f015a}', warn = '\u{f002a}', info = '\u{f02fd}', hint = '\u{f0335}' },
}

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    opts = {
      flavour = 'macchiato',
      transparent_background = true,
      float = { transparent = false, solid = false }, -- floats keep a surface colour so they read against the transparent editor
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        treesitter = true,
        notify = true,
        noice = true,
        which_key = true,
        telescope = { enabled = true },
        trouble = true,
        mason = true,
        dap = true,
        dap_ui = true,
        neotest = true,
        flash = true,
        indent_blankline = { enabled = true, colored_indent_levels = false },
        render_markdown = true,
        native_lsp = { enabled = true, underlines = { errors = { 'undercurl' }, warnings = { 'undercurl' } } },
      },
    },
    config = function(_, opts)
      require('catppuccin').setup(opts)
      vim.cmd.colorscheme('catppuccin')
    end,
  },
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        theme = 'auto',
        globalstatus = true,
        component_separators = '',
        section_separators = { left = '\u{e0b4}', right = '\u{e0b6}' },
      },
      sections = {
        lualine_a = { { 'mode', separator = { left = '\u{e0b6}', right = '\u{e0b4}' }, padding = { left = 1, right = 1 } } },
        lualine_b = { 'branch', 'diff' },
        lualine_c = { { 'filename', path = 1, symbols = { modified = ' \u{f444}', readonly = ' \u{f023}' } }, 'diagnostics' },
        lualine_x = { 'lsp_status', 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { { 'location', separator = { left = '\u{e0b6}', right = '\u{e0b4}' }, padding = { left = 1, right = 1 } } },
      },
      extensions = { 'nvim-tree', 'trouble', 'quickfix', 'lazy', 'mason', 'fugitive' },
    },
  },
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim', 'rcarriga/nvim-notify' },
    opts = {
      lsp = {
        -- render LSP markdown (hover, signature) with treesitter, and let cmp use it
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
          ['cmp.entry.get_documentation'] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
    },
  },
  { 'christoomey/vim-tmux-navigator' },
  {
    'rcarriga/nvim-notify',
    opts = { background_colour = '#24273a', render = 'compact', stages = 'fade', timeout = 2500, max_width = 60 },
  },
  { 'norcalli/nvim-colorizer.lua', config = function() require('colorizer').setup() end },
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    keys = {
      { '<leader>e', '<cmd>NvimTreeFindFileToggle<cr>', desc = 'File tree' },
    },
    opts = {
      disable_netrw = true,
      hijack_cursor = true,
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = { enable = true, update_root = false },
      view = { width = { min = 32, max = 50 }, preserve_window_proportions = true, signcolumn = 'no', cursorline = true },
      renderer = {
        root_folder_label = ':t', -- "dotfiles", not "~/dotfiles/.."
        group_empty = true,
        full_name = true,
        -- colour the status icons, not the names: coloured names turn a dirty tree into noise
        highlight_git = 'icon',
        highlight_diagnostics = 'none',
        highlight_opened_files = 'none',
        highlight_modified = 'icon',
        indent_markers = { enable = true, icons = { corner = '\u{2514}', edge = '\u{2502}', item = '\u{2502}', none = ' ' } },
        icons = {
          git_placement = 'right_align',
          diagnostics_placement = 'right_align',
          modified_placement = 'right_align',
          padding = ' ',
          show = { file = true, folder = true, folder_arrow = false, git = true, diagnostics = true, modified = true },
          glyphs = {
            git = icons.git,
            modified = '\u{f444}',
            folder = {
              arrow_closed = '\u{f054}',
              arrow_open = '\u{f078}',
              default = '\u{f07b}',
              open = '\u{f07c}',
              empty = '\u{f114}',
              empty_open = '\u{f115}',
              symlink = '\u{f482}',
              symlink_open = '\u{f482}',
            },
          },
        },
      },
      git = { enable = true, ignore = false, show_on_dirs = true, show_on_open_dirs = false },
      diagnostics = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = false,
        icons = { error = icons.diag.error, warning = icons.diag.warn, info = icons.diag.info, hint = icons.diag.hint },
      },
      modified = { enable = true, show_on_dirs = true, show_on_open_dirs = false },
      filters = {
        dotfiles = false,
        git_ignored = false,
        -- noise that is never worth looking at; everything else (dotfiles, ignored files) stays visible
        custom = { '^\\.git$', '^node_modules$', '^\\.DS_Store$', '^__pycache__$', '^target$' },
      },
      actions = {
        open_file = { quit_on_open = false, window_picker = { enable = false } },
        change_dir = { enable = false },
      },
      on_attach = function(bufnr)
        local api = require('nvim-tree.api')
        api.config.mappings.default_on_attach(bufnr)
        local function map(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = 'tree: ' .. desc, nowait = true }) end
        local function node_dir()
          local node = api.tree.get_node_under_cursor()
          return node.type == 'directory' and node.absolute_path or vim.fs.dirname(node.absolute_path)
        end
        map('l', api.node.open.edit, 'Open')
        map('h', api.node.navigate.parent_close, 'Close folder')
        map('L', api.node.open.vertical, 'Open in vsplit')
        map('<C-t>', api.node.open.tab, 'Open in tab')
        map('?', api.tree.toggle_help, 'Help')
        map('<leader>ff', function() require('telescope.builtin').find_files({ cwd = node_dir() }) end, 'Find files in folder')
        map('<leader>fg', function() require('telescope.builtin').live_grep({ cwd = node_dir() }) end, 'Grep in folder')
      end,
    },
  },
}
