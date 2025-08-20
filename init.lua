-- Neovim configuration file
-- Main entry point for the configuration

-- Load configuration options and keymaps
require("config.options")
require("config.keymaps")

-- LazyVim package manager initialization
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- use the stable branch
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath) -- add lazy.nvim to runtime path

-- Set up plugins using Lazy.nvim
require("lazy").setup("plugins")

-- Set transparent background for various UI elements
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NonText", { bg = "none" })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
