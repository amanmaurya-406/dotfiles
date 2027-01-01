-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight on yank',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op {
      higroup = 'Visual',
      timeout = 300,
    }
  end,
})

-- Enable line number for man pages
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'man',
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.wo.wrap = true
    vim.bo.bufhidden = 'wipe'
  end,
})

--- save and load folds automatically in views
--- go to last loc when opening a buffer
local views = vim.api.nvim_create_augroup('views', { clear = true })
vim.api.nvim_create_autocmd('BufWinLeave', {
  group = views,
  pattern = '?*',
  command = 'silent! mkview',
})
vim.api.nvim_create_autocmd('BufWinEnter', {
  group = views,
  pattern = '?*',
  command = 'silent! loadview',
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = {
    'Trouble',
    'alpha',
    'dashboard',
    'fzf',
    'help',
    'lazy',
    'mason',
    'neo-tree',
    'notify',
    'sidekick_terminal',
    'snacks_dashboard',
    'snacks_notif',
    'snacks_terminal',
    'snacks_win',
    'toggleterm',
    'trouble',
  },
  callback = function()
    vim.b.miniindentscope_disable = true
  end,
})

vim.api.nvim_create_autocmd('User', {
  pattern = 'SnacksDashboardOpened',
  callback = function(data)
    vim.b[data.buf].miniindentscope_disable = true
  end,
})
