-- Code formatting and linting configuration

return {
    {
        "nvimtools/none-ls.nvim", -- None-ls for formatting and diagnostics
        event = "BufReadPre",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            local null_ls = require("null-ls")
            local formatting = null_ls.builtins.formatting
            local diagnostics = null_ls.builtins.diagnostics

            null_ls.setup({
                sources = {
                    -- Python formatting and linting
                    formatting.black.with({ extra_args = { "--fast" } }),
                    diagnostics.ruff,

                    -- C/C++ formatting
                    formatting.clang_format.with({
                        extra_args = { "-style=file" } -- Use project's .clang-format
                    }),
                    -- Rust formatting
                    formatting.rustfmt,

                    -- Additional tools
                    formatting.stylua,  -- Lua formatting
                    formatting.prettier, -- Markdown/JSON/YAML formatting
                },
                on_attach = function(client)
                    -- Форматирование при сохранении
                    if client.supports_method("textDocument/formatting") then
                        vim.api.nvim_create_autocmd("BufWritePre", {
                            group = vim.api.nvim_create_augroup("LspFormatting", { clear = true }),
                            callback = function()
                                vim.lsp.buf.format({ async = false })
                            end
                        })
                    end
                end
            })
        end
    },

    -- Automatic installation of formatters
    {
        "jay-babu/mason-null-ls.nvim",
        opts = {
            ensure_installed = {
                "black", -- Python formatter
                "clang-format", -- C/C++ formatter
                "stylua", -- Lua luaformatter
                "prettier", -- Web formatter
                "ruff", -- Python linter
            },
            automatic_installation = true, -- Auto-install missing tools
        }
    }
}
