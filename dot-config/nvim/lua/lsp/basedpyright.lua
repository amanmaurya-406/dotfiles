local M = {}

function M.setup(capabilities)
  vim.lsp.config('basedpyright', {
    capabilities = capabilities,

    settings = {
      basedpyright = {
        analysis = {
          typeCheckingMode = 'standard',
          autoImportCompletions = true,
          diagnosticMode = 'openFilesOnly',
        },
      },
    },
  })
end

return M
