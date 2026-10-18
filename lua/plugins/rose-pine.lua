-- lua/plugins/rose-pine.lua
-- return {
-- 	"rose-pine/neovim",
-- 	name = "rose-pine",
-- 	config = function()
-- 		require("rose-pine").setup({
-- 			variant = "dawn", -- или "moon", "dawn"
-- 			styles = {
-- 				bold = true,
-- 				italic = false,
-- 				transparency = false,
-- 			},
-- 			groups = {
-- 				border = "muted",
-- 				link = "iris",
-- 				panel = "surface",
-- 			},
-- 		})
--
-- 		vim.cmd("colorscheme rose-pine")
-- 	end,
-- }

-- --
-- return {
-- 	"morhetz/gruvbox",
-- 	name = "gruvbox",
-- 	lazy = false,
-- 	priority = 1000,
-- 	config = function()
-- 		-- Глобальные настройки ДО загрузки темы
-- 		vim.g.gruvbox_italic = 0 -- убираем курсив
-- 		vim.g.gruvbox_bold = 0 -- убираем жирный
-- 		vim.g.gruvbox_italicize_comments = 0 -- точно убираем курсив из комментариев
-- 		vim.g.gruvbox_italicize_strings = 0 -- убираем курсив из строк
-- 		vim.g.gruvbox_contrast_light = "hard" -- контраст: "hard", "medium", "soft"
--
-- 		-- Светлая тема
-- 		vim.o.background = "light"
-- 		vim.cmd("colorscheme gruvbox")
-- 	end,
-- }
-- Тема oldbook — только установка плагина.
-- Применение и сброс bold/italic вынесены в lua/core/theme.lua,
-- чтобы переключением всех тем управлял один менеджер.
return {
	"gko/oldbook-theme",
	name = "oldbook",
	lazy = false,
	priority = 1000,
}
