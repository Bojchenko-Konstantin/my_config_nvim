return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",  -- Рекомендуется добавить для обновления парсеров
        config = function()
            require('nvim-treesitter.configs').setup({
                ensure_installed = {"python", "typescript", "javascript", "lua", "markdown", "markdown_inline"},
                auto_install = true,
                highlight = { 
                    enable = true,
                }
            })
        end
    }
}
