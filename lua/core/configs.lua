-- Python provider: явно указываем системный python3 с установленным pynvim,
-- чтобы избежать ошибки "invalid version: """ при определении провайдера.
vim.g.python3_host_prog = "/usr/bin/python3"

-- Линейные номера
vim.wo.number = true -- Показать абсолютные номера строк
vim.wo.relativenumber = true -- Показать относительные номера строк (относительно текущей позиции)
-- Всегда показываем колонку знаков (git/диагностика), чтобы текст не «дёргался».
vim.opt.signcolumn = "yes"

-- Кастомная колонка слева. Раскладка: знаки  пробел  номер  пробел  код.
--   %s            — знаки (git-метки, иконки диагностики);
--   первый пробел — отступ между знаками и номером строки;
--   %{% ... %}    — текущая строка подсвечивается как CursorLineNr, остальные — LineNr,
--                   при этом сохраняется логика relativenumber;
--   последний пробел — отступ между номером строки и началом кода.
vim.opt.statuscolumn = "%s %{%v:relnum == 0 ? '%#CursorLineNr#' . v:lnum : '%#LineNr#' . v:relnum%} "

-- Фон колонки знаков и номеров строк делаем таким же, как у кода (Normal),
-- чтобы слева не было полосы другого цвета. Применяем при каждой смене темы.
-- Для прозрачных тем (Normal без фона) колонку тоже делаем прозрачной (bg = NONE),
-- а номера строк перекрашиваем в спокойный читаемый цвет, чтобы они не сливались
-- с обоями и при этом не были кричаще-яркими.
local function flatten_gutter()
	local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
	local bg = normal.bg -- nil → тема прозрачная
	local transparent = bg == nil
	local groups = {
		"SignColumn",
		"LineNr",
		"LineNrAbove",
		"LineNrBelow",
		"CursorLineNr",
		"FoldColumn",
		"DiagnosticSignError",
		"DiagnosticSignWarn",
		"DiagnosticSignInfo",
		"DiagnosticSignHint",
		"GitSignsAdd",
		"GitSignsChange",
		"GitSignsDelete",
	}
	for _, g in ipairs(groups) do
		local hl = vim.api.nvim_get_hl(0, { name = g, link = false })
		-- bg = nil в nvim_set_hl означает «без фона» (прозрачный) — ровно то,
		-- что нужно прозрачным темам; для непрозрачных подставляем фон кода.
		vim.api.nvim_set_hl(0, g, { fg = hl.fg, bg = bg, bold = hl.bold, italic = hl.italic })
	end

	if transparent then
		-- Неактивные номера — приглушённый сине-серый: читается и на тёмных,
		-- и на светлых участках обоев, но не отвлекает от кода.
		local dim = "#8a93ac"
		vim.api.nvim_set_hl(0, "LineNr", { fg = dim })
		vim.api.nvim_set_hl(0, "LineNrAbove", { fg = dim })
		vim.api.nvim_set_hl(0, "LineNrBelow", { fg = dim })
		-- Номер текущей строки — светлый и жирный, хорошо выделяется.
		vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#e6e9f0", bold = true })
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("FlattenGutter", { clear = true }),
	callback = function()
		vim.schedule(flatten_gutter)
	end,
})
flatten_gutter() -- на случай, если цветовая схема уже применена

-- Настройки мыши
vim.opt.mouse = "a" -- Включить мышь во всех режимах (a = all)
vim.opt.mousefocus = true -- Автоматически фокусировать окно при наведении мыши

-- Буфер обмена
vim.opt.clipboard = "unnamedplus" -- Использовать системный буфер обмена (Ctrl+C/Ctrl+V)
-- В WSL работаем с буфером Windows напрямую через win32yank (без WSLg)
if vim.fn.has("wsl") == 1 and vim.fn.executable("win32yank.exe") == 1 then
	vim.g.clipboard = {
		name = "win32yank-wsl",
		copy = {
			["+"] = "win32yank.exe -i --crlf",
			["*"] = "win32yank.exe -i --crlf",
		},
		paste = {
			["+"] = "win32yank.exe -o --lf",
			["*"] = "win32yank.exe -o --lf",
		},
		cache_enabled = 0,
	}
end

-- Настройки отступов
vim.opt.shiftwidth = 4 -- Размер отступа при использовании >> и <<
vim.opt.tabstop = 4 -- Количество пробелов, которое заменяет табуляция
vim.opt.softtabstop = 4 -- Количество пробелов при нажатии Tab в режиме вставки
vim.opt.expandtab = true -- Преобразовать табы в пробелы (рекомендуется добавить)

-- Другие настройки
vim.opt.scrolloff = 8 -- Минимальное количество строк выше/ниже курсора при прокрутке
vim.opt.wrap = false -- Не переносить длинные строки

-- Внешний вид
vim.opt.termguicolors = true -- Включить 24-битные цвета (лучшая цветопередача)

-- Работа с файлами
vim.opt.encoding = "utf-8" -- Кодировка файлов по умолчанию
vim.opt.fileencoding = "utf-8" -- Кодировка для новых файлов
vim.opt.backup = false -- Отключить создание резервных копий
vim.opt.writebackup = false -- Отключить резервное копирование перед записью

-- Интерфейс
vim.opt.splitright = true -- Новые вертикальные окна открываются справа
vim.opt.splitbelow = true -- Новые горизонтальные окна открываются снизу

-- Перенос текста
vim.opt.wrap = true -- Включить перенос строк
vim.opt.linebreak = true -- Переносить по словам, а не по символам
vim.opt.breakindent = true -- Сохранять отступ при переносе строк

-- Уменьшите время ожидания для быстрых последовательностей клавиш
vim.opt.timeoutlen = 500

-- Убираем дублирование команд в командной строке
vim.opt.cmdheight = 0 -- Минимальная высота командной строки (0 = скрыта, пока не используется)
vim.opt.showcmd = false -- Не показывать последнюю команду в строке состояния
vim.opt.showmode = false -- Не показывать режим (у тебя lualine это делает)
