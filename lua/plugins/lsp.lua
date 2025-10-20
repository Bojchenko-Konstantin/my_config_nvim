return {
    {
        'neovim/nvim-lspconfig',
        config = function()
            require('lspconfig')
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('pyright')          -- Python
            vim.lsp.enable('tsserver')         -- TypeScript/JavaScript
            vim.lsp.enable('eslint')           -- ESLint для линтинга
            vim.lsp.enable('html')             -- HTML
            vim.lsp.enable('cssls')            -- CSS
            vim.lsp.enable('jsonls')           -- JSON
            vim.lsp.enable('emmet_ls')         -- Emmet для HTML/CSS
            vim.lsp.enable('tailwindcss')      -- Tailwind CSS
            vim.lsp.enable('marksman')         -- Markdown
            vim.lsp.enable('dockerls')         -- Docker
        end
    },
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {"lua_ls", "pyright", "eslint", "html", "cssls", "jsonls", "emmet_ls", "tailwindcss", "marksman", "dockerls"}
            })
        end
    }
}
