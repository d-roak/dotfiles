-- adapters (codelldb, delve, debugpy) are installed by mason-tool-installer in lsp.lua
local mason_bin = vim.fn.stdpath('data') .. '/mason/bin/'

return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      { 'rcarriga/nvim-dap-ui', dependencies = { 'nvim-neotest/nvim-nio' } },
      'leoluz/nvim-dap-go',
      'mfussenegger/nvim-dap-python',
    },
    keys = {
      { '<leader>db', function() require('dap').toggle_breakpoint() end, desc = 'Breakpoint' },
      { '<leader>dB', function() require('dap').set_breakpoint(vim.fn.input('Condition: ')) end, desc = 'Conditional breakpoint' },
      { '<leader>dc', function() require('dap').continue() end, desc = 'Continue / start' },
      { '<leader>di', function() require('dap').step_into() end, desc = 'Step into' },
      { '<leader>do', function() require('dap').step_over() end, desc = 'Step over' },
      { '<leader>dO', function() require('dap').step_out() end, desc = 'Step out' },
      { '<leader>dr', function() require('dap').repl.toggle() end, desc = 'REPL' },
      { '<leader>dl', function() require('dap').run_last() end, desc = 'Run last' },
      { '<leader>dx', function() require('dap').terminate() end, desc = 'Terminate' },
      { '<leader>du', function() require('dapui').toggle() end, desc = 'Debug UI' },
      { '<leader>de', function() require('dapui').eval() end, mode = { 'n', 'v' }, desc = 'Evaluate' },
    },
    config = function()
      local dap, dapui = require('dap'), require('dapui')
      dapui.setup()
      dap.listeners.after.event_initialized['dapui'] = function() dapui.open() end
      dap.listeners.before.event_terminated['dapui'] = function() dapui.close() end
      dap.listeners.before.event_exited['dapui'] = function() dapui.close() end

      require('dap-go').setup({ delve = { path = mason_bin .. 'dlv' } })
      require('dap-python').setup(vim.fn.stdpath('data') .. '/mason/packages/debugpy/venv/bin/python')

      dap.adapters.codelldb = {
        type = 'server',
        port = '${port}',
        executable = { command = mason_bin .. 'codelldb', args = { '--port', '${port}' } },
      }
      dap.configurations.rust = {
        {
          name = 'Launch binary',
          type = 'codelldb',
          request = 'launch',
          program = function() return vim.fn.input('Executable: ', vim.fn.getcwd() .. '/target/debug/', 'file') end,
          cwd = '${workspaceFolder}',
          stopOnEntry = false,
        },
      }
    end,
  },
}
