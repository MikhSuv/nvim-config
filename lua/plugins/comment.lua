-- Comment plugin configuration

return {
    "numToStr/Comment.nvim",
    config = function()
      require("Comment").setup({
        padding = true, -- Add space after comment marker
        toggler = { line = ",cc", block = ",cb" }, -- Toggle mappings
        opleader = { line = ",c", block = ",b" }, -- Operator-pending mappings
      })
    end,
}
