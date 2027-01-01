return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },

  keys = {
    {
      '<leader>F',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      desc = 'Format buffer',
    },
  },

  opts = {
    notify_on_error = true,

    format_on_save = function(bufnr)
      local disabled = { 'lua', 'c', 'cpp', 'rust' }

      if vim.tbl_contains(disabled, vim.bo[bufnr].filetype) then
        return nil
      end

      return {
        timeout_ms = 500,
        lsp_format = 'fallback',
      }
    end,

    formatters_by_ft = {
      lua = { 'stylua' },
      c = { 'clang_format' },
      cpp = { 'clang_format' },
      python = { 'ruff_format' },
      rust = { 'rustfmt' },

      -- Conform can also run multiple formatters sequentially and You can use
      -- 'stop_after_first' to run the first available formatter from the list
      -- python = { 'isort', 'black', stop_after_first = true },
    },
  },
}
