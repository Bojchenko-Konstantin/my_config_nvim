-- lua/core/theme.lua
-- Менеджер тем: применение, сохранение выбора между сессиями и удобное переключение.
--
-- Использование:
--   :Theme            — открыть выбор темы (через vim.ui.select / dressing)
--   :Theme <name>     — сразу применить тему по имени
--   <leader>th        — открыть выбор темы
--   ]t / [t           — следующая / предыдущая тема по кругу
--
-- Выбранная тема запоминается в файле state и восстанавливается при старте.

local M = {}

-- Файл, где хранится имя последней выбранной темы (вне git-репозитория конфига).
local state_file = vim.fn.stdpath("state") .. "/last_colorscheme.txt"

-- Сброс bold/italic для Vim-script темы oldbook (у неё нет таких настроек).
local function reset_oldbook_styles()
	vim.defer_fn(function()
		for _, group in ipairs(vim.fn.getcompletion("", "highlight")) do
			local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
			if hl.bold or hl.italic then
				vim.api.nvim_set_hl(0, group, { bold = false, italic = false })
			end
		end
	end, 50)
end

-- Список доступных тем. apply() настраивает фон/опции и применяет colorscheme.
M.themes = {
	{
		name = "oldbook",
		desc = "Oldbook (светлая, по умолчанию)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("oldbook")
			reset_oldbook_styles()
		end,
	},
	{
		name = "catppuccin-mocha",
		desc = "Catppuccin Mocha (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
	{
		name = "catppuccin-macchiato",
		desc = "Catppuccin Macchiato (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("catppuccin-macchiato")
		end,
	},
	{
		name = "catppuccin-frappe",
		desc = "Catppuccin Frappe (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("catppuccin-frappe")
		end,
	},
	{
		name = "catppuccin-latte",
		desc = "Catppuccin Latte (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("catppuccin-latte")
		end,
	},
	{
		name = "gruvbox-material-dark",
		desc = "Gruvbox Material (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("gruvbox-material")
		end,
	},
	{
		name = "gruvbox-material-light",
		desc = "Gruvbox Material (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("gruvbox-material")
		end,
	},
	{
		name = "cyberdream",
		desc = "Cyberdream (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("cyberdream")
		end,
	},
	{
		name = "cyberdream-light",
		desc = "Cyberdream (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("cyberdream")
		end,
	},
	{
		name = "kanagawa-wave",
		desc = "Kanagawa Wave (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("kanagawa-wave")
		end,
	},
	{
		name = "kanagawa-dragon",
		desc = "Kanagawa Dragon (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("kanagawa-dragon")
		end,
	},
	{
		name = "kanagawa-lotus",
		desc = "Kanagawa Lotus (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("kanagawa-lotus")
		end,
	},
	{
		name = "tokyonight-night",
		desc = "Tokyonight Night (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("tokyonight-night")
		end,
	},
	{
		name = "tokyonight-storm",
		desc = "Tokyonight Storm (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("tokyonight-storm")
		end,
	},
	{
		name = "tokyonight-moon",
		desc = "Tokyonight Moon (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("tokyonight-moon")
		end,
	},
	{
		name = "tokyonight-day",
		desc = "Tokyonight Day (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("tokyonight-day")
		end,
	},
	{
		name = "rose-pine",
		desc = "Rosé Pine (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("rose-pine-main")
		end,
	},
	{
		name = "rose-pine-moon",
		desc = "Rosé Pine Moon (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("rose-pine-moon")
		end,
	},
	{
		name = "rose-pine-dawn",
		desc = "Rosé Pine Dawn (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("rose-pine-dawn")
		end,
	},
	{
		name = "nord",
		desc = "Nord (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("nord")
		end,
	},
	{
		name = "everforest-dark",
		desc = "Everforest (тёмная)",
		apply = function()
			vim.o.background = "dark"
			vim.cmd.colorscheme("everforest")
		end,
	},
	{
		name = "everforest-light",
		desc = "Everforest (светлая)",
		apply = function()
			vim.o.background = "light"
			vim.cmd.colorscheme("everforest")
		end,
	},
}

local function find(name)
	for i, t in ipairs(M.themes) do
		if t.name == name then
			return t, i
		end
	end
end

local function save(name)
	pcall(vim.fn.writefile, { name }, state_file)
end

local function load_saved()
	local ok, lines = pcall(vim.fn.readfile, state_file)
	if ok and lines and lines[1] and lines[1] ~= "" then
		return lines[1]
	end
end

-- Применить тему по имени и запомнить выбор.
function M.set(name, silent)
	local theme = find(name)
	if not theme then
		vim.notify("Тема не найдена: " .. tostring(name), vim.log.levels.WARN)
		return false
	end
	local ok, err = pcall(theme.apply)
	if not ok then
		vim.notify("Не удалось применить тему '" .. name .. "': " .. tostring(err), vim.log.levels.ERROR)
		return false
	end
	M.current = name
	save(name)
	if not silent then
		vim.notify("Тема: " .. name)
	end
	return true
end

-- Переключение по кругу: step = 1 (вперёд) или -1 (назад).
function M.cycle(step)
	local _, idx = find(M.current or "")
	idx = idx or 1
	local next_idx = ((idx - 1 + step) % #M.themes) + 1
	M.set(M.themes[next_idx].name)
end

-- Простой выбор через vim.ui.select (фолбэк, если нет telescope).
function M.pick_select()
	vim.ui.select(M.themes, {
		prompt = "Выберите тему:",
		format_item = function(t)
			local mark = (t.name == M.current) and "● " or "  "
			return mark .. t.desc
		end,
	}, function(choice)
		if choice then
			M.set(choice.name)
		end
	end)
end

-- Выбор темы через Telescope с живым превью при перемещении по списку.
function M.pick_telescope()
	local ok, pickers = pcall(require, "telescope.pickers")
	if not ok then
		return M.pick_select()
	end
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")

	local original = M.current -- чтобы вернуть тему при отмене
	local confirmed = false

	-- Применяем выделенную тему как превью (без сохранения).
	local function preview()
		local entry = action_state.get_selected_entry()
		if entry and entry.value then
			pcall(entry.value.apply)
		end
	end

	pickers
		.new({}, {
			prompt_title = "Темы",
			finder = finders.new_table({
				results = M.themes,
				entry_maker = function(t)
					return { value = t, display = t.desc, ordinal = t.name .. " " .. t.desc }
				end,
			}),
			sorter = conf.generic_sorter({}),
			attach_mappings = function(prompt_bufnr, _)
				-- живое превью при движении по списку
				actions.move_selection_next:enhance({ post = preview })
				actions.move_selection_previous:enhance({ post = preview })
				-- при закрытии без выбора — вернуть исходную тему
				actions.close:enhance({
					post = function()
						if not confirmed and original then
							M.set(original, true)
						end
					end,
				})
				-- подтверждение выбора
				actions.select_default:replace(function()
					local entry = action_state.get_selected_entry()
					confirmed = true
					actions.close(prompt_bufnr)
					if entry and entry.value then
						M.set(entry.value.name)
					end
				end)
				return true
			end,
		})
		:find()

	-- превью первой (выделенной) темы сразу после открытия
	vim.schedule(preview)
end

-- Интерактивный выбор темы (Telescope, если доступен).
M.pick = M.pick_telescope

function M.setup()
	-- Применяем сохранённую тему (или kanagawa-wave по умолчанию).
	M.set(load_saved() or "kanagawa-wave", true)

	vim.api.nvim_create_user_command("Theme", function(opts)
		if opts.args ~= "" then
			M.set(opts.args)
		else
			M.pick()
		end
	end, {
		nargs = "?",
		complete = function()
			return vim.tbl_map(function(t)
				return t.name
			end, M.themes)
		end,
		desc = "Выбрать/применить тему",
	})

	vim.keymap.set("n", "<leader>th", M.pick, { desc = "Выбрать тему" })
	vim.keymap.set("n", "]t", function()
		M.cycle(1)
	end, { desc = "Следующая тема" })
	vim.keymap.set("n", "[t", function()
		M.cycle(-1)
	end, { desc = "Предыдущая тема" })
end

return M
