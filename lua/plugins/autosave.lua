-- Auto-save plugin configuration

return {
    "Pocco81/auto-save.nvim",
    config = function()
        -- Set up auto-save with default settings
        require("auto-save").setup()
    end,
}
