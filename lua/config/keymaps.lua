-- Key mapping configuration

-- Set leader key to comma
vim.g.mapleader = ',' 

-- Insert mode mappings
vim.keymap.set('i', 'jk', '<Esc>', { noremap = true }) -- Quick escape from insert mode

-- Normal mode mappings
vim.keymap.set('n', ',<Space>', ':nohlsearch<CR>', { noremap = true }) -- Clear search highlight

vim.keymap.set('n', 'H', 'gT', { noremap = true }) -- Go to previous tab
vim.keymap.set('n', 'L', 'gt', { noremap = true }) -- Go to next tab

vim.keymap.set('n', ',f', ':Telescope find_files<CR>', { noremap = true }) -- Find files with Telescope
vim.keymap.set('n', ',g', ':Telescope live_grep<CR>', { noremap = true }) -- Live grep with Telescope

vim.keymap.set('n', 'gw', ':bp|bd #<CR>', { noremap = true, silent = true }) -- Close current buffer

-- Manual formatting with LSP
vim.keymap.set("n", "<leader>fm", vim.lsp.buf.format, { desc = "Format Buffer" }) 

-- Format selected text in visual mode
vim.keymap.set("v", "<leader>fm", function()
vim.lsp.buf.format({ range = {
    ["start"] = vim.api.nvim_buf_get_mark(0, "<"),
    ["end"] = vim.api.nvim_buf_get_mark(0, ">")
  }})
end, { desc = "Format Selection" })
