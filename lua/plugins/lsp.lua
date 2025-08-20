-- LSP and auto-completion setup

return {
    -- Mason for managing LSP servers
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} }, -- Main Mason plugin
            "neovim/nvim-lspconfig",  -- LSP configuration
        },
    },

    -- Auto-completion engine
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp", -- LSP source
            "hrsh7th/cmp-buffer", -- Buffer words source
            "hrsh7th/cmp-path", -- File paths source
            "L3MON4D3/LuaSnip", -- Snippet engine
        },
        config = function()
            local cmp = require("cmp")
            cmp.setup({
                sources = {
                    { name = "nvim_lsp" },  -- LSP completions
                    {
                        name = "buffer", -- Buffer words completions
                        option = {
                            get_bufnrs = function()
                                return vim.api.nvim_list_bufs()
                            end,
                            keyword_length = 3 -- Minimum word length for completion
                        }
                    },
                    { name = "path" },  -- File path completions
                },
                mapping = cmp.mapping.preset.insert({
                    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm selection
                    ["<C-Space>"] = cmp.mapping.complete(), -- Trigger completion
                }),

                completion = {
                    autocomplete = false, -- Don't auto-popup completion
                },

                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body) -- Expand snippets
                    end,
                },
            })
        end
    }
}
