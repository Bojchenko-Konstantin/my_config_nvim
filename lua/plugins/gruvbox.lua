return {
	{
		"sainnhe/gruvbox-material",
		lazy = false,
		priority = 1000,
		config = function()
			-- ========================
			-- ОСНОВНЫЕ НАСТРОЙКИ
			-- ========================

			-- Контрастность фона (ОБЯЗАТЕЛЬНАЯ настройка)
			vim.g.gruvbox_material_background = "medium" -- 'soft', 'medium', 'hard'

			-- Цветовая палитра
			vim.g.gruvbox_material_foreground = "mix" -- 'material', 'mix', 'original'

			-- ========================
			-- ВНЕШНИЙ ВИД
			-- ========================

			-- Прозрачный фон
			vim.g.gruvbox_material_transparent_background = 0 -- 0 = выкл, 1 = вкл

			-- Улучшение контраста для разделителей и строки статуса
			vim.g.gruvbox_material_ui_contrast = "low" -- 'low', 'high'

			-- Отображение курсора
			vim.g.gruvbox_material_cursor = "auto" -- 'auto', 'red', 'orange', 'yellow', 'green', 'aqua', 'blue', 'purple'

			-- ========================
			-- ТИПОГРАФИКА
			-- ========================

			-- Курсив
			vim.g.gruvbox_material_enable_italic = 0
			vim.g.gruvbox_material_disable_italic_comment = 0

			-- Жирный шрифт
			vim.g.gruvbox_material_enable_bold = 0

			-- ========================
			-- СИНТАКСИС И ВЫДЕЛЕНИЕ
			-- ========================

			-- Стиль выделения в визуальном режиме
			vim.g.gruvbox_material_visual = "grey background" -- 'grey background', 'reverse', 'black background', 'red background'

			-- Подсветка текущего слова
			vim.g.gruvbox_material_current_word = "grey background" -- 'grey background', 'bold', 'underline', 'italic'

			-- ========================
			-- ДИАГНОСТИКИ (LSP)
			-- ========================

			vim.g.gruvbox_material_diagnostic_text_highlight = 1
			vim.g.gruvbox_material_diagnostic_line_highlight = 1
			vim.g.gruvbox_material_diagnostic_virtual_text = "colored" -- 'grey', 'colored'

			-- ========================
			-- ПРИМЕНЕНИЕ ТЕМЫ
			-- ========================

			vim.o.termguicolors = true
			vim.o.background = "dark" -- 'dark' или 'light'
			vim.cmd("colorscheme gruvbox-material")
		end,
	},
}
