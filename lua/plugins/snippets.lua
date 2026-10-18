return {
	{
		"L3MON4D3/LuaSnip",
		version = "2.*", -- Рекомендуется указывать версию 2.x
		build = "make install_jsregexp",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
		config = function()
			local luasnip = require("luasnip")
			local types = require("luasnip.util.types")

			-- Загрузка сниппетов из friendly-snippets (включая Python)
			require("luasnip.loaders.from_vscode").lazy_load()

			-- Настройка LuaSnip
			luasnip.config.set_config({
				history = true,
				updateevents = "TextChanged,TextChangedI",
				enable_autosnippets = true,
				ext_opts = {
					[types.choiceNode] = {
						active = {
							virt_text = { { "← Выбор", "Comment" } },
						},
					},
				},
			})

			-- Горячие клавиши
			vim.keymap.set({ "i", "s" }, "<C-j>", function()
				if luasnip.expand_or_jumpable() then
					luasnip.expand_or_jump()
				end
			end, { silent = true })

			vim.keymap.set({ "i", "s" }, "<C-k>", function()
				if luasnip.jumpable(-1) then
					luasnip.jump(-1)
				end
			end, { silent = true })

			vim.keymap.set({ "i", "s" }, "<C-l>", function()
				if luasnip.choice_active() then
					luasnip.change_choice(1)
				end
			end)

			-- Кастомные сниппеты для Python
			local s = luasnip.snippet
			local t = luasnip.text_node
			local i = luasnip.insert_node
			local fmt = require("luasnip.extras.fmt").fmt

			-- Сниппет для if __name__ == "__main__"
			luasnip.add_snippets("python", {
				s("main", {
					t('if __name__ == "__main__":'),
					t({ "", "\t" }),
					i(1, "pass"),
				}),

				-- Альтернативный вариант с форматированием
				s(
					"ifmain",
					fmt(
						[[
        if __name__ == "__main__":
            {}
        ]],
						{
							i(1, "main()"),
						}
					)
				),

				-- Дополнительные полезные сниппеты для Python
				s(
					"cls",
					fmt(
						[[
        class {}:
            def __init__(self{}):
                {}
        ]],
						{
							i(1, "ClassName"),
							i(2),
							i(3, "pass"),
						}
					)
				),

				s(
					"def",
					fmt(
						[[
        def {}({}):
            {}
        ]],
						{
							i(1, "function_name"),
							i(2),
							i(3, "pass"),
						}
					)
				),

				s(
					"for",
					fmt(
						[[
        for {} in {}:
            {}
        ]],
						{
							i(1, "item"),
							i(2, "iterable"),
							i(3, "pass"),
						}
					)
				),
			})

			-- Автозагрузка Lua сниппетов из папки
			require("luasnip.loaders.from_lua").lazy_load({ paths = "~/.config/nvim/lua/snippets" })

			-- Команды для управления сниппетами
			vim.api.nvim_create_user_command("LuaSnipEdit", function()
				require("luasnip.loaders.from_lua").edit_snippet_files()
			end, {})
		end,
	},
}
