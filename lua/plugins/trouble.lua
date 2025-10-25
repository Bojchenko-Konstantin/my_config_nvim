return {
    {
        "folke/trouble.nvim",
        opts = {},
        cmd = "Trouble",
        keys = {
            {
                "<leader>tt",
                "<cmd>Trouble diagnostics toggle focus=true<cr>",
                desc = "Все диагностики (ошибки, предупреждения)",
            },
            {
                "<leader>t",
                "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
                desc = "Диагностики текущего файла",
            },
            {
                "<leader>cs",
                "<cmd>Trouble symbols toggle focus=false<cr>",
                desc = "Символы в документе (функции, классы)",
            },
            {
                "<leader>cl",
                "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
                desc = "LSP: определения, ссылки и др.",
            },
            {
                "<leader>tl",
                "<cmd>Trouble loclist toggle<cr>",
                desc = "Список локаций (location list)",
            },
            {
                "<leader>tf",
                "<cmd>Trouble qflist toggle<cr>",
                desc = "Быстрые исправления (quickfix list)",
            },
        },
    }
}
