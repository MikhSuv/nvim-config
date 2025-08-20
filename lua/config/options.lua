-- Neovim options configuration

-- Interface option
vim.opt.mouse = "a" -- Enable mouse in all modes
vim.opt.encoding = "utf-8" -- Set encoding to UTF-8
vim.opt.fileencoding = "utf-8" -- Set file encoding to UTF-8
vim.opt.number = true -- Show line numbers
vim.opt.cursorline = false -- Highlight current line
vim.opt.scrolloff = 7 -- Minimum lines to keep above/below cursor

-- File handling options
vim.opt.swapfile = false -- Disable swap files

-- Indentation options
vim.opt.tabstop = 4 -- Number of spaces a tab counts for
vim.opt.softtabstop = 4 -- Number of spaces a tab counts for while editing
vim.opt.shiftwidth = 4 -- Size of an indent
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.autoindent = true -- Auto indent
vim.opt.smartindent = true -- Smart auto indent

-- File format options
vim.opt.fileformat = "unix" -- Use Unix line endings
-- Window management options
vim.opt.splitbelow = true -- New horizontal splits open below
vim.opt.splitright = true -- New vertical splits open to the right

--Colors and highlighting
vim.opt.termguicolors = true  -- Enable true color support

