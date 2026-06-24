return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  config = function()
    local util = require 'conform.util'

    require('conform').setup {
      format_on_save = function(bufnr)
        return {
          timeout_ms = 3000,
          lsp_fallback = vim.bo[bufnr].filetype ~= 'python',
        }
      end,
      formatters_by_ft = {
        vue = { 'prettier' },
        javascript = { 'prettier' },
        typescript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescriptreact = { 'prettier' },
        json = { 'prettier' },
        html = { 'prettier' },
        css = { 'prettier' },
        scss = { 'prettier' },
        yaml = { 'prettier' },
        markdown = { 'prettier' },
        lua = { 'stylua' },
        python = { 'autopep8' },
      },
      formatters = {
        autopep8 = {
          cwd = util.root_file {
            'setup.cfg',
            'pyproject.toml',
            '.git',
          },
        },
      },
    }
  end,
}
