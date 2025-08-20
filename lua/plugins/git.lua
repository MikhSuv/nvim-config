-- Git integration plugins


return {
    -- Git status indicators in the gutter
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                signcolumn = true,         -- Show signs in the gutter
                current_line_blame = true, -- Show blame for current line
            })
        end
    },

    -- Git commands inside Neovim
    { "tpope/vim-fugitive" },

    -- Git diff viewer
    {
        "sindrets/diffview.nvim",
        config = function()
            -- Key mapping to open diff view
            vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<cr>")
        end
    }
}
