local M = {}

function M.setup(capabilities)
  vim.lsp.config('rust_analyzer', {

    capabilities = capabilities,

    -- checked in order, so workspaces resolve to the top-level Cargo.lock
    root_markers = { 'Cargo.lock', 'Cargo.toml', '.git' },

    settings = {
      ['rust-analyzer'] = {
        checkOnSave = false,

        diagnostics = {
          experimental = { enable = true },
        },

        cargo = {
          allFeatures = true,
        },
      },
    },
  })
end

return M
