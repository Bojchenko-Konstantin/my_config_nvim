-- return {
-- 	"akinsho/bufferline.nvim",
-- 	version = "*",
-- 	dependencies = {
-- 		"nvim-tree/nvim-web-devicons",
-- 	},
-- 	config = function()
-- 		local bg_bar = "#c8b898"
-- 		local fg_inactive = "#8c7050"
-- 		local fg_active = "#4a2810"
-- 		local border_color = "#b0a080"
-- 		local error_color = "#d04040"
-- 		local warn_color = "#b08040"
-- 		local info_color = "#609080"
--
-- 		require("nvim-web-devicons").setup({
-- 			color_icons = false,
-- 			override = {
-- 				default_icon = {
-- 					color = fg_inactive,
-- 					cterm_color = "brown",
-- 				},
-- 			},
-- 		})
--
-- 		require("bufferline").setup({
-- 			options = {
-- 				mode = "buffers",
-- 				style_preset = require("bufferline").style_preset.no_italic,
-- 				themable = true,
-- 				numbers = "none",
-- 				close_command = "bdelete! %d",
-- 				right_mouse_command = "bdelete! %d",
-- 				left_mouse_command = "buffer %d",
-- 				middle_mouse_command = nil,
-- 				indicator = {
-- 					style = "icon",
-- 					icon = "▎",
-- 				},
-- 				buffer_close_icon = "󰅖",
-- 				modified_icon = "●",
-- 				close_icon = "",
-- 				left_trunc_marker = "",
-- 				right_trunc_marker = "",
-- 				name_formatter = function(buf)
-- 					if buf.name:match("%.md") then
-- 						return vim.fn.fnamemodify(buf.name, ":t:r")
-- 					end
-- 				end,
-- 				max_name_length = 18,
-- 				max_prefix_length = 15,
-- 				truncate_names = true,
-- 				tab_size = 18,
-- 				diagnostics = "nvim_lsp",
-- 				diagnostics_update_in_insert = false,
-- 				diagnostics_indicator = function(count, level, diagnostics_dict, context)
-- 					local icon = level:match("error") and " " or " "
-- 					return " " .. icon .. count
-- 				end,
-- 				offsets = {
-- 					{
-- 						filetype = "NvimTree",
-- 						text = "File Explorer",
-- 						text_align = "center",
-- 						separator = true,
-- 					},
-- 				},
-- 				color_icons = false,
-- 				show_buffer_icons = true,
-- 				show_buffer_close_icons = true,
-- 				show_close_icon = true,
-- 				show_tab_indicators = true,
-- 				persist_buffer_sort = true,
-- 				separator_style = "thin",
-- 				enforce_regular_tabs = false,
-- 				always_show_bufferline = true,
-- 				hover = {
-- 					enabled = true,
-- 					delay = 200,
-- 					reveal = { "close" },
-- 				},
-- 				sort_by = "insert_after_current",
-- 				left_padding = 0,
-- 				right_padding = 0,
-- 			},
-- 			highlights = {
-- 				fill = { fg = fg_inactive, bg = bg_bar },
-- 				background = { fg = fg_inactive, bg = bg_bar },
--
-- 				buffer = { fg = fg_inactive, bg = bg_bar },
-- 				buffer_visible = { fg = fg_inactive, bg = bg_bar },
-- 				buffer_selected = { fg = fg_active, bg = bg_bar, bold = true, italic = false },
--
-- 				numbers = { fg = fg_inactive, bg = bg_bar },
-- 				numbers_visible = { fg = fg_inactive, bg = bg_bar },
-- 				numbers_selected = { fg = fg_active, bg = bg_bar, bold = true, italic = false },
--
-- 				separator = { fg = border_color, bg = bg_bar },
-- 				separator_visible = { fg = border_color, bg = bg_bar },
-- 				separator_selected = { fg = border_color, bg = bg_bar },
--
-- 				indicator_selected = { fg = fg_inactive, bg = bg_bar },
--
-- 				modified = { fg = fg_inactive, bg = bg_bar },
-- 				modified_visible = { fg = fg_inactive, bg = bg_bar },
-- 				modified_selected = { fg = fg_inactive, bg = bg_bar },
--
-- 				close_button = { fg = fg_inactive, bg = bg_bar },
-- 				close_button_visible = { fg = fg_inactive, bg = bg_bar },
-- 				close_button_selected = { fg = fg_active, bg = bg_bar },
--
-- 				error = { fg = error_color, bg = bg_bar },
-- 				error_visible = { fg = error_color, bg = bg_bar },
-- 				error_selected = { fg = error_color, bg = bg_bar },
-- 				error_diagnostic = { fg = error_color, bg = bg_bar },
-- 				error_diagnostic_visible = { fg = error_color, bg = bg_bar },
-- 				error_diagnostic_selected = { fg = error_color, bg = bg_bar },
--
-- 				warning = { fg = warn_color, bg = bg_bar },
-- 				warning_visible = { fg = warn_color, bg = bg_bar },
-- 				warning_selected = { fg = warn_color, bg = bg_bar },
-- 				warning_diagnostic = { fg = warn_color, bg = bg_bar },
-- 				warning_diagnostic_visible = { fg = warn_color, bg = bg_bar },
-- 				warning_diagnostic_selected = { fg = warn_color, bg = bg_bar },
--
-- 				info = { fg = info_color, bg = bg_bar },
-- 				info_visible = { fg = info_color, bg = bg_bar },
-- 				info_selected = { fg = info_color, bg = bg_bar },
-- 				info_diagnostic = { fg = info_color, bg = bg_bar },
-- 				info_diagnostic_visible = { fg = info_color, bg = bg_bar },
-- 				info_diagnostic_selected = { fg = info_color, bg = bg_bar },
--
-- 				hint = { fg = info_color, bg = bg_bar },
-- 				hint_visible = { fg = info_color, bg = bg_bar },
-- 				hint_selected = { fg = info_color, bg = bg_bar },
-- 				hint_diagnostic = { fg = info_color, bg = bg_bar },
-- 				hint_diagnostic_visible = { fg = info_color, bg = bg_bar },
-- 				hint_diagnostic_selected = { fg = info_color, bg = bg_bar },
--
-- 				diagnostic = { fg = fg_inactive, bg = bg_bar },
-- 				diagnostic_visible = { fg = fg_inactive, bg = bg_bar },
-- 				diagnostic_selected = { fg = fg_active, bg = bg_bar },
--
-- 				duplicate = { fg = fg_inactive, bg = bg_bar, italic = true },
-- 				duplicate_visible = { fg = fg_inactive, bg = bg_bar, italic = true },
-- 				duplicate_selected = { fg = fg_active, bg = bg_bar, italic = true },
--
-- 				tab = { fg = fg_inactive, bg = bg_bar },
-- 				tab_selected = { fg = fg_active, bg = bg_bar },
-- 				tab_close = { fg = error_color, bg = bg_bar },
--
-- 				pick = { fg = fg_inactive, bg = bg_bar },
-- 				pick_visible = { fg = fg_inactive, bg = bg_bar },
-- 				pick_selected = { fg = fg_active, bg = bg_bar },
--
-- 				offset_separator = { fg = border_color, bg = bg_bar },
-- 			},
-- 		})
--
-- 		-- ЖЁСТКОЕ ПЕРЕОПРЕДЕЛЕНИЕ ВСЕХ ГРУПП ПОСЛЕ ЗАГРУЗКИ
-- 		vim.defer_fn(function()
-- 			local groups = {
-- 				"BufferLineFill",
-- 				"BufferLineBackground",
-- 				"BufferLineBuffer",
-- 				"BufferLineBufferVisible",
-- 				"BufferLineBufferSelected",
-- 				"BufferLineTab",
-- 				"BufferLineTabSelected",
-- 				"BufferLineCloseButton",
-- 				"BufferLineCloseButtonVisible",
-- 				"BufferLineCloseButtonSelected",
-- 				"BufferLineIcon",
-- 				"BufferLineIconSelected",
-- 			}
-- 			for _, group in ipairs(groups) do
-- 				local is_selected = group:match("Selected") ~= nil
-- 				vim.api.nvim_set_hl(0, group, {
-- 					fg = is_selected and fg_active or fg_inactive,
-- 					bg = bg_bar,
-- 					bold = is_selected,
-- 				})
-- 			end
-- 		end, 200)
-- 	end,
-- }
return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		-- Цвета берём из активной цветовой схемы (как lualine theme="auto"),
		-- поэтому буферная строка совпадает с темой и переключается вместе с ней.
		-- Фолбэк-значения — палитра oldbook (на случай отсутствия highlight-группы).
		local function get_hl(name, attr, fallback)
			local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
			if hl[attr] then
				return string.format("#%06x", hl[attr])
			end
			return fallback
		end

		require("nvim-web-devicons").setup({
			color_icons = false,
		})

		-- Иконки типов файлов рисуются через автогенерируемые группы
		-- BufferLineDevIcon* — bufferline подмешивает им НЕПРОЗРАЧНЫЙ фон,
		-- из-за чего над прозрачной темой под иконкой видна тёмная плашка,
		-- не совпадающая с фоном вкладки. Сбрасываем им фон на bg вкладки.
		-- Группы создаются лениво (при показе буфера нового типа), поэтому
		-- функцию дёргаем и из setup, и из автокоманда на открытие буфера.
		local function flatten_devicons()
			local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
			local bg_bar = normal.bg and string.format("#%06x", normal.bg) or "NONE"
			for _, name in ipairs(vim.fn.getcompletion("BufferLineDevIcon", "highlight")) do
				local h = vim.api.nvim_get_hl(0, { name = name, link = false })
				vim.api.nvim_set_hl(0, name, { fg = h.fg, bg = bg_bar, bold = h.bold })
			end
		end

		local function build()
			-- Для прозрачных тем (Normal без фона) делаем буферную строку
			-- прозрачной (bg = NONE), иначе берётся непрозрачный фолбэк и сверху
			-- появляется сплошная полоса.
			local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
			local bg_bar = normal.bg and string.format("#%06x", normal.bg) or "NONE"
			local fg_inactive = get_hl("Comment", "fg", "#8c7050")
			local fg_active = get_hl("Normal", "fg", "#4a2810")
			local border_color = get_hl("WinSeparator", "fg", "#b0a080")
			local error_color = get_hl("DiagnosticError", "fg", "#d04040")
			local warn_color = get_hl("DiagnosticWarn", "fg", "#b08040")
			local info_color = get_hl("DiagnosticInfo", "fg", "#609080")

			vim.api.nvim_set_hl(0, "DevIconDefault", { fg = fg_inactive })

			return bg_bar, fg_inactive, fg_active, border_color, error_color, warn_color, info_color
		end

		local function setup()
			local bg_bar, fg_inactive, fg_active, border_color, error_color, warn_color, info_color = build()

		require("bufferline").setup({
			options = {
				mode = "buffers",
				style_preset = require("bufferline").style_preset.no_italic,
				themable = true,
				numbers = "none",
				close_command = "bdelete! %d",
				right_mouse_command = "bdelete! %d",
				left_mouse_command = "buffer %d",
				middle_mouse_command = nil,
				indicator = {
					style = "icon",
					icon = "▎",
				},
				buffer_close_icon = "󰅖",
				modified_icon = "●",
				close_icon = "",
				left_trunc_marker = "",
				right_trunc_marker = "",
				name_formatter = function(buf)
					if buf.name:match("%.md") then
						return vim.fn.fnamemodify(buf.name, ":t:r")
					end
				end,
				max_name_length = 18,
				max_prefix_length = 15,
				truncate_names = true,
				tab_size = 18,
				diagnostics = "nvim_lsp",
				diagnostics_update_in_insert = false,
				diagnostics_indicator = function(count, level, diagnostics_dict, context)
					local icon = level:match("error") and " " or " "
					return " " .. icon .. count
				end,
				offsets = {
					{
						filetype = "NvimTree",
						text = "File Explorer",
						text_align = "center",
						separator = true,
					},
				},
				color_icons = false,
				show_buffer_icons = true,
				show_buffer_close_icons = true,
				show_close_icon = true,
				show_tab_indicators = true,
				persist_buffer_sort = true,
				separator_style = "thin",
				enforce_regular_tabs = false,
				always_show_bufferline = true,
				hover = {
					enabled = true,
					delay = 200,
					reveal = { "close" },
				},
				sort_by = "insert_after_current",
				left_padding = 0,
				right_padding = 0,
			},
			highlights = {
				fill = { fg = fg_inactive, bg = bg_bar },
				background = { fg = fg_inactive, bg = bg_bar },

				buffer = { fg = fg_inactive, bg = bg_bar },
				buffer_visible = { fg = fg_inactive, bg = bg_bar },
				buffer_selected = { fg = fg_active, bg = bg_bar, bold = true, italic = false },

				numbers = { fg = fg_inactive, bg = bg_bar },
				numbers_visible = { fg = fg_inactive, bg = bg_bar },
				numbers_selected = { fg = fg_active, bg = bg_bar, bold = true, italic = false },

				separator = { fg = border_color, bg = bg_bar },
				separator_visible = { fg = border_color, bg = bg_bar },
				separator_selected = { fg = border_color, bg = bg_bar },

				indicator_selected = { fg = fg_inactive, bg = bg_bar },

				modified = { fg = fg_inactive, bg = bg_bar },
				modified_visible = { fg = fg_inactive, bg = bg_bar },
				modified_selected = { fg = fg_inactive, bg = bg_bar },

				close_button = { fg = fg_inactive, bg = bg_bar },
				close_button_visible = { fg = fg_inactive, bg = bg_bar },
				close_button_selected = { fg = fg_active, bg = bg_bar },

				error = { fg = error_color, bg = bg_bar },
				error_visible = { fg = error_color, bg = bg_bar },
				error_selected = { fg = error_color, bg = bg_bar },
				error_diagnostic = { fg = error_color, bg = bg_bar },
				error_diagnostic_visible = { fg = error_color, bg = bg_bar },
				error_diagnostic_selected = { fg = error_color, bg = bg_bar },

				warning = { fg = warn_color, bg = bg_bar },
				warning_visible = { fg = warn_color, bg = bg_bar },
				warning_selected = { fg = warn_color, bg = bg_bar },
				warning_diagnostic = { fg = warn_color, bg = bg_bar },
				warning_diagnostic_visible = { fg = warn_color, bg = bg_bar },
				warning_diagnostic_selected = { fg = warn_color, bg = bg_bar },

				info = { fg = info_color, bg = bg_bar },
				info_visible = { fg = info_color, bg = bg_bar },
				info_selected = { fg = info_color, bg = bg_bar },
				info_diagnostic = { fg = info_color, bg = bg_bar },
				info_diagnostic_visible = { fg = info_color, bg = bg_bar },
				info_diagnostic_selected = { fg = info_color, bg = bg_bar },

				hint = { fg = info_color, bg = bg_bar },
				hint_visible = { fg = info_color, bg = bg_bar },
				hint_selected = { fg = info_color, bg = bg_bar },
				hint_diagnostic = { fg = info_color, bg = bg_bar },
				hint_diagnostic_visible = { fg = info_color, bg = bg_bar },
				hint_diagnostic_selected = { fg = info_color, bg = bg_bar },

				diagnostic = { fg = fg_inactive, bg = bg_bar },
				diagnostic_visible = { fg = fg_inactive, bg = bg_bar },
				diagnostic_selected = { fg = fg_active, bg = bg_bar },

				duplicate = { fg = fg_inactive, bg = bg_bar, italic = true },
				duplicate_visible = { fg = fg_inactive, bg = bg_bar, italic = true },
				duplicate_selected = { fg = fg_active, bg = bg_bar, italic = true },

				tab = { fg = fg_inactive, bg = bg_bar },
				tab_selected = { fg = fg_active, bg = bg_bar },
				tab_close = { fg = error_color, bg = bg_bar },

				pick = { fg = fg_inactive, bg = bg_bar },
				pick_visible = { fg = fg_inactive, bg = bg_bar },
				pick_selected = { fg = fg_active, bg = bg_bar },

				offset_separator = { fg = border_color, bg = bg_bar },
			},
		})

		-- ЖЁСТКОЕ ПЕРЕОПРЕДЕЛЕНИЕ ВСЕХ ГРУПП, ВКЛЮЧАЯ DIAGNOSTIC
		vim.defer_fn(function()
			local groups = {
				-- Основные
				"BufferLineFill",
				"BufferLineBackground",
				"BufferLineBuffer",
				"BufferLineBufferVisible",
				"BufferLineBufferSelected",
				"BufferLineTab",
				"BufferLineTabSelected",
				"BufferLineCloseButton",
				"BufferLineCloseButtonVisible",
				"BufferLineCloseButtonSelected",
				"BufferLineIcon",
				"BufferLineIconSelected",
				-- Diagnostic (все с одним фоном!)
				"BufferLineError",
				"BufferLineErrorVisible",
				"BufferLineErrorSelected",
				"BufferLineErrorDiagnostic",
				"BufferLineErrorDiagnosticVisible",
				"BufferLineErrorDiagnosticSelected",
				"BufferLineWarning",
				"BufferLineWarningVisible",
				"BufferLineWarningSelected",
				"BufferLineWarningDiagnostic",
				"BufferLineWarningDiagnosticVisible",
				"BufferLineWarningDiagnosticSelected",
				"BufferLineInfo",
				"BufferLineInfoVisible",
				"BufferLineInfoSelected",
				"BufferLineInfoDiagnostic",
				"BufferLineInfoDiagnosticVisible",
				"BufferLineInfoDiagnosticSelected",
				"BufferLineHint",
				"BufferLineHintVisible",
				"BufferLineHintSelected",
				"BufferLineHintDiagnostic",
				"BufferLineHintDiagnosticVisible",
				"BufferLineHintDiagnosticSelected",
				"BufferLineDiagnostic",
				"BufferLineDiagnosticVisible",
				"BufferLineDiagnosticSelected",
			}
			for _, group in ipairs(groups) do
				local is_selected = group:match("Selected") ~= nil
				local fg = fg_inactive
				if group:match("Error") then
					fg = error_color
				elseif group:match("Warning") then
					fg = warn_color
				elseif group:match("Info") then
					fg = info_color
				elseif group:match("Hint") then
					fg = info_color
				elseif is_selected then
					fg = fg_active
				end
				vim.api.nvim_set_hl(0, group, {
					fg = fg,
					bg = bg_bar,
					bold = is_selected,
				})
			end

			-- Разделители и индикаторы: при separator_style="thin" bufferline
			-- генерирует их сам — берёт почти белый fg и НЕПРОЗРАЧНУЮ тёмную
			-- подложку, из-за чего над прозрачной темой появляются яркие
			-- вертикальные полосы. Принудительно: спокойный тон границы + bg.
				local line_groups = {
					"BufferLineSeparator",
					"BufferLineSeparatorVisible",
					"BufferLineSeparatorSelected",
					"BufferLineOffsetSeparator",
					"BufferLineTabSeparator",
					"BufferLineTabSeparatorSelected",
					"BufferLineIndicatorVisible",
					"BufferLineIndicatorSelected",
				}
				for _, group in ipairs(line_groups) do
					vim.api.nvim_set_hl(0, group, { fg = border_color, bg = bg_bar })
				end

				flatten_devicons()
		end, 200)
		end

		setup()

		-- При открытии буфера нового типа bufferline создаёт свежую
		-- BufferLineDevIcon*-группу с непрозрачным фоном — сбрасываем его.
		vim.api.nvim_create_autocmd({ "BufWinEnter", "BufAdd" }, {
			group = vim.api.nvim_create_augroup("BufferlineFlattenIcons", { clear = true }),
			callback = function()
				vim.schedule(flatten_devicons)
			end,
		})

		-- Перетемизируем буферную строку при смене цветовой схемы (:Theme, ]t/[t).
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("BufferlineRetheme", { clear = true }),
			callback = function()
				vim.schedule(setup)
			end,
		})
	end,
}
