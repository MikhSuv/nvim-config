-- Main plugin specification file for Lazy.nvim

return {
    -- Package manager
    { "folke/lazy.nvim" },

    -- LSP & autocomplete
    { import = "plugins.lsp" },

    -- Color scheme
    { import = "plugins.color" },

    -- Telescope file finder
    { import = "plugins.telescope" },

    -- Git integration
    { import = "plugins.git" },

    -- Commenting utilities
    { import = "plugins.comment" },

    -- Auto-save functionality
    { import = "plugins.autosave" },

    -- Code formatting 
    { import = "plugins.formatting" },

}
