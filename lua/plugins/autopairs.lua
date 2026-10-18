return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			local npairs = require("nvim-autopairs")
			local Rule = require("nvim-autopairs.rule")

			-- Основные настройки
			npairs.setup({
				enable = true,

				-- Отключаем в нежелательных режимах
				disable_filetype = { "TelescopePrompt", "spectre_panel", "help" },
				disable_in_macro = true,
				disable_in_visualblock = false,
				disable_in_replace_mode = true,

				-- Пары символов для Python
				pairs = {
					["("] = ")",
					["["] = "]",
					["{"] = "}",
					["'"] = "'",
					['"'] = '"',
				},

				-- Используем Treesitter для умного определения контекста
				check_ts = true,

				-- Настройки Treesitter для Python
				ts_config = {
					python = {
						"string",
						"comment",
						"function",
						"method",
						"class",
						"number",
						"boolean",
						"parameter",
						"keyword_argument",
					},
				},

				-- Продвинутые настройки
				enable_check_bracket_line = true,
				enable_bracket_in_quote = true,
				enable_abbr = false,

				-- Управление Backspace
				map_bs = true,
				map_c_h = false,
				map_c_w = false,

				-- Быстрое оборачивание текста
				fast_wrap = {
					map = "<M-e>", -- Alt+e
					chars = { "{", "[", "(", '"', "'" },
					pattern = [=[[%'%"%)%>%]%)%}%,]]=],
					end_key = "$",
					keys = "qwertyuiopzxcvbnmasdfghjkl",
					check_comma = true,
					highlight = "Search",
					highlight_grey = "Comment",
				},

				-- Ломать историю undo при закрытии пары
				break_undo = true,
			})

			-- ========================================
			-- ПРОСТЫЕ КАСТОМНЫЕ ПРАВИЛА ДЛЯ PYTHON
			-- ========================================

			-- 1. Правило для f-строк
			local cond = require("nvim-autopairs.conds")
			npairs.add_rule(Rule('f"', '"', "python"))

			-- 2. Для raw строк
			npairs.add_rule(Rule('r"', '"', "python"))

			-- 3. Для triple кавычек
			npairs.add_rule(Rule('"""', '"""', "python"))
			npairs.add_rule(Rule("'''", "'''", "python"))

			-- 4. Правило для аннотаций типов (->)
			npairs.add_rule(Rule("->", " ", "python"):with_pair(function(opts)
				return opts.char == " "
			end))

			-- ========================================
			-- ИНТЕГРАЦИЯ С NVIM-CMP
			-- ========================================
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			local cmp = require("cmp")

			if cmp then
				cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
			end

			-- ========================================
			-- ПОЛЕЗНЫЕ КОМАНДЫ
			-- ========================================
			vim.api.nvim_create_user_command("AutoPairsToggle", function()
				if npairs.state.disabled then
					npairs.enable()
					print("AutoPairs: Включен")
				else
					npairs.disable()
					print("AutoPairs: Выключен")
				end
			end, {})
		end,
	},
}
