return {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            flavour = "mocha", -- Выбор темы: "latte", "frappe", "macchiato", "mocha"
            transparent_background = false, -- Прозрачный фон
            term_colors = true, -- Установить цвета терминала
            styles = {
                comments = { "italic" }, -- Стили для комментариев
                conditionals = { "italic" },
                functions = {},
                keywords = {},
                strings = {},
                variables = {},
            },
            integrations = {
                cmp = true,
                gitsigns = true,
                nvimtree = true,
                telescope = true,
                treesitter = true,
                -- Для других плагинов смотрите документацию
            },
        })
        vim.cmd.colorscheme "catppuccin"
    end
}
