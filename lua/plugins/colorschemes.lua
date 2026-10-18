-- lua/plugins/colorschemes.lua
-- Установка плагинов с темами. Сами темы здесь НЕ применяются —
-- выбором и переключением занимается lua/core/theme.lua.
-- Текущая тема oldbook осталась в lua/plugins/rose-pine.lua (тоже только установка).

return {
	-- Catppuccin: варианты latte (светлый), frappe, macchiato, mocha (тёмные)
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "mocha", -- дефолтный вариант, при переключении задаётся явно
			background = { light = "latte", dark = "mocha" },
			term_colors = true,
			styles = {
				comments = {},
				keywords = {},
				strings = {},
			},
		},
	},

	-- Gruvbox Material (sainnhe) — Vim-script тема, настраивается через vim.g.* до colorscheme
	{
		"sainnhe/gruvbox-material",
		lazy = false,
		priority = 1000,
		init = function()
			vim.g.gruvbox_material_background = "medium" -- "soft" | "medium" | "hard"
			vim.g.gruvbox_material_better_performance = 1
			vim.g.gruvbox_material_enable_italic = 0
			vim.g.gruvbox_material_disable_italic_comment = 1
			vim.g.gruvbox_material_enable_bold = 0
		end,
	},

	-- Cyberdream (scottmckendry)
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			italic_comments = false,
			hide_fillchars = false,
			borderless_pickers = false,
			theme = { variant = "default" }, -- "default" | "light"
			-- Повышенная насыщенность — акценты ярче и контрастнее над обоями.
			-- Влияет только на НЕпереопределённые ниже цвета (blue/orange/yellow/
			-- red/green/cyan), т.к. colors применяется уже после saturation.
			saturation = 0.9, -- < 1 = спокойнее акценты (чуть подняли)
			-- Розово-неоновую тройку держим спокойной (плохо читается над обоями),
			-- остальное отдаём на откуп saturation. Только для тёмного варианта.
			colors = {
				dark = {
					magenta = "#c79bd6", -- было #ff5ef1 — мягкая орхидея (Statement/@module)
					pink = "#e09bb4", -- было #ff5ea0 — приглушённая роза (Special/constructor)
					purple = "#a78bd6", -- было #bd5eff — спокойная лаванда (Type/Operator)
					cyan = "#82bcc4", -- было #5ef1ff — приглушённый тил (Boolean/PreProc)
					green = "#98bb6c", -- было #5eff6c — мягкий шалфейный (kanagawa springGreen, строки)
				},
			},
			-- Комментарии и докстринги по умолчанию серые (#7b8496) и плохо читаются —
			-- делаем тот же серый, но ярче. Цвета зависят от тёмного/светлого варианта.
			overrides = function()
				local dark = vim.o.background ~= "light"
				local comment = dark and "#b3bccf" or "#4a5563" -- ярче блёклого grey
				return {
					Comment = { fg = comment },
					["@comment"] = { fg = comment },
					["@comment.documentation"] = { fg = comment },
					["@string.documentation"] = { fg = comment },
					["@string.documentation.python"] = { fg = comment },
					-- Имена типов/классов (@type) — золотисто-оранжевый.
					Type = { fg = "#f2ba6a" },
					["@type"] = { fg = "#f2ba6a" },
					["@type.builtin"] = { fg = "#f2ba6a" },
					-- Ключевые слова — коралловый. @keyword.* линкуются на Keyword
					-- и наследуют цвет; control-flow задаём явно (они идут от Statement).
					Keyword = { fg = "#e46876" },
					Conditional = { fg = "#e46876" },
					Repeat = { fg = "#e46876" },
					Exception = { fg = "#e46876" },
					-- Операторы — тот же коралл, но слегка ярче. @operator и
					-- @keyword.operator линкуются на Operator и наследуют цвет.
					Operator = { fg = "#f07b88" },
				}
			end,
		},
	},

	-- Kanagawa (wave/dragon — тёмные, lotus — светлая)
	{
		"rebelot/kanagawa.nvim",
		name = "kanagawa",
		lazy = false,
		priority = 1000,
		opts = {
			theme = "wave",
			background = { dark = "wave", light = "lotus" },
			commentStyle = { italic = false },
			keywordStyle = { italic = false },
		},
	},

	-- Tokyonight (night/storm/moon — тёмные, day — светлая)
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			style = "night",
			styles = {
				comments = { italic = false },
				keywords = { italic = false },
			},
		},
	},

	-- Rose Pine (main/moon — тёмные, dawn — светлая)
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = false,
		priority = 1000,
		opts = {
			styles = { italic = false },
		},
	},

	-- Nord
	{
		"shaunsingh/nord.nvim",
		lazy = false,
		priority = 1000,
	},

	-- Everforest (sainnhe) — Vim-script, настройка через vim.g.* до colorscheme
	{
		"sainnhe/everforest",
		lazy = false,
		priority = 1000,
		init = function()
			vim.g.everforest_background = "medium" -- "soft" | "medium" | "hard"
			vim.g.everforest_better_performance = 1
			vim.g.everforest_enable_italic = 0
			vim.g.everforest_disable_italic_comment = 1
		end,
	},
}
