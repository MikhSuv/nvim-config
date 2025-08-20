-- Color scheme and syntax highlighting configuration

return {
    -- Tokyo Night color scheme
    {
        "folke/tokyonight.nvim",
        lazy = false,    -- Load immediatly
        priority = 1000, -- High priority to ensure it loads first
        config = function()
            -- Set up Tokyo Night with transparent background
            require("tokyonight").setup({ transparent = true })
            -- Apply the color scheme
            vim.cmd.colorscheme("tokyonight-moon")
        end
    },

    -- Treesitter for advanced syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate", -- Command to run when installing/updating
        config = function()
            require("nvim-treesitter.configs").setup({
                -- Languages to ensure are installed
                ensure_installed = { "c", "cpp", "python", "rust", "fortran", "lua", "bash" },
                 -- Enable syntax highlighting
                highlight = { enable = true },
            })
        end
    }
}
