return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false, -- ветка main не поддерживает ленивую загрузку
        build = ":TSUpdate", -- обновлять парсеры вместе с плагином
        config = function()
            local ts = require("nvim-treesitter")

            ts.install({ "python", "typescript", "javascript", "lua", "markdown", "markdown_inline" })

            -- Подсветка (и аналог прежнего auto_install): для любого filetype с доступным
            -- парсером ставим его при первом открытии и включаем подсветку.
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("UserTreesitter", {}),
                callback = function(ev)
                    local lang = vim.treesitter.language.get_lang(ev.match)
                    if not lang or not vim.tbl_contains(ts.get_available(), lang) then
                        return
                    end
                    local function start()
                        if vim.api.nvim_buf_is_valid(ev.buf) then
                            pcall(vim.treesitter.start, ev.buf, lang)
                        end
                    end
                    if vim.tbl_contains(ts.get_installed(), lang) then
                        start()
                    else
                        ts.install({ lang }):await(vim.schedule_wrap(start))
                    end
                end,
            })
        end,
    },
}
