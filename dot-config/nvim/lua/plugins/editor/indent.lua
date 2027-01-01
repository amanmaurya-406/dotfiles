return {
  -- Detect tabstop and shiftwidth automatically
  {
    'NMAC427/guess-indent.nvim',
    event = 'BufReadPost',
    enabled = true,

    opts = {},
  },

  -- Draws guides for every indent level
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    event = 'BufReadPre',
    enabled = true,

    opts = {
      indent = {
        char = '┊',
        tab_char = '│',
      },
      scope = {
        -- disable it when mini-indentscope is enabled
        enabled = false,
        show_start = false,
        show_end = false,

        -- THIS highlights the innermost indent only
        highlight = { 'IblScope' },
      },
    },
  },
}
