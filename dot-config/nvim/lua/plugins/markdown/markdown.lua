return {
  'MeanderingProgrammer/render-markdown.nvim',

  ft = { 'markdown' },

  dependencies = {
    'nvim-treesitter/nvim-treesitter',
    'nvim-tree/nvim-web-devicons',
  },

  opts = {
    heading = {
      position = 'inline',
    },

    completions = {
      lsp = { enabled = true }
    },
  },
}
