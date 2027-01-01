-- Line and layout
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = 'yes'      -- keep signcolumn on by default
vim.opt.cursorline = true       -- highlight the current line
vim.opt.scrolloff = 10          -- keep context above and below the cursor

-- Wrapping and whitespace
vim.opt.wrap = true             -- wrap long lines
vim.opt.breakindent = true      -- wrapped line repeats indent
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣', }

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true        -- use spaces when <Tab> is inserted
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true       -- case-insensitive
vim.opt.smartcase = true        -- unless you type a capital

-- Folding
vim.opt.foldmethod = 'indent'   -- fold based on indentation
vim.opt.foldenable = true       -- enable folding by default
vim.opt.foldlevel = 99          -- keep everything open unless folded manually

-- Splits and UI
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.winborder = "rounded"   -- borders on floating windows
vim.opt.showmode = false        -- assumes statusline shows the current mode
vim.opt.cmdheight = 0           -- hide the command-line bar entirely when not in use

-- Input and timing
vim.opt.mouse = 'a'             -- Enable mouse support in all modes
vim.opt.updatetime = 250        -- Decrease update time
vim.opt.timeoutlen = 1500       -- Decrease mapped sequence wait time

-- Files and clipboard
vim.opt.undofile = true         -- save undo information in a file
vim.opt.confirm = true          -- ask instead of failing on :q
vim.schedule(function()         -- deferred to avoid slowing startup
  vim.opt.clipboard = 'unnamedplus'
end)

-- Remember folds and cursor position
vim.opt.viewoptions = { 'folds', 'cursor' }

-- Open files and URLs without waiting on xdg-open (linux only)
local open = vim.ui.open

---@diagnostic disable-next-line: duplicate-set-field
vim.ui.open = function(path, opts)
  if not (opts and opts.cmd) then
    opts = { cmd = { 'sh', '-c', 'xdg-open "$1" >/dev/null 2>&1 &', 'sh' } }
  end
  return open(path, opts)
end
