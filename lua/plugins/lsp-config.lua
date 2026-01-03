return {
    {
        "mason-org/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    {
        "mason-org/mason-lspconfig.nvim",
        config = function()
            require("mason-lspconfig").setup {
                ensure_installed = { "lua_ls", "gopls" },
            }
        end
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.lsp.config('lua_ls', {
                cmd = { 'lua-language-server' },
                root_markers = {
                    '.luarc.json',
                    '.luarc.jsonc',
                    '.luacheckrc',
                    '.stylua.toml',
                    'stylua.toml',
                    'selene.toml',
                    'selene.yml',
                    '.git'
                },
            })
            vim.lsp.config('gopls', {
                cmd = { 'gopls' },
                root_markers = {
                    'go.work',
                    'go.mod',
                    '.git'
                },
            })
            -- Enable the LSP servers
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('gopls')
            -- Keymaps
            vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
            vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
            vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
        end
    }
}
