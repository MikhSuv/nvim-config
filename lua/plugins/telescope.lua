-- Telescope fuzzy finder configuration

return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        config = function()
            require("telescope").setup({
                defaults = {
                    file_ignore_patterns = { "node_modules", ".git" }, -- Ignore these directories
                    layout_strategy = "vertical",                      -- Use vertical layout
                },
                extensions = {
                    fzf = { fuzzy = true } -- Enable fuzzy finding
                }
            })
            -- Load the fzf extension
            require("telescope").load_extension("fzf")
        end
    },
}
