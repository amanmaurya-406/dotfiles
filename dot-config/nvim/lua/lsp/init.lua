local M = {}

function M.setup(capabilities)
  require('lsp.lua_ls').setup(capabilities)
  require('lsp.clangd').setup(capabilities)
  require('lsp.basedpyright').setup(capabilities)
  require('lsp.ruff').setup(capabilities)
  require('lsp.rust_analyzer').setup(capabilities)

  -- Enable servers
  vim.lsp.enable {
    'lua_ls',
    'clangd',
    'basedpyright',
    'ruff',
    'rust_analyzer',
  }
end

return M
