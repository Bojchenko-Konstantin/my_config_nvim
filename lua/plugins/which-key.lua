return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		plugins = {
			marks = true, -- показывает метки
			registers = true, -- показывает регистры
			spelling = {
				enabled = true, -- включить проверку орфографии
				suggestions = 20, -- количество предложений
			},
			presets = {
				operators = true, -- операторы like d, y, c
				motions = true, -- движения like j, k, h, l
				text_objects = true, -- текстовые объекты
				windows = true, -- управление окнами
				nav = true, -- навигация з/ц
				z = true, -- команды z
				g = true, -- команды g
			},
		},
		icons = {
			breadcrumb = "»", -- символ для отображения иерархии
			separator = "➜", -- разделитель между группой и описанием
			group = "+", -- символ для обозначения группы
		},
		win = {
			-- настройки окна which-key
			no_overlap = true,
			padding = { 1, 2 }, -- [top/bottom, left/right]
			title = true,
			title_pos = "center",
			zindex = 1000,
			border = "rounded",
		},
		layout = {
			spacing = 3, -- расстояние между элементами
			align = "left", -- выравнивание
		},
		show_help = true, -- показывать справку
		show_keys = true, -- показывать клавиши
		disable = {
			buftypes = {},
			filetypes = {},
		},
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)

		-- Регистрация всех групп и клавиш
		-- Группа: Файлы и буферы
		wk.add({
			{ "<leader>w", group = "Сохранение файлов" },
			{ "<leader>q", group = "Закрытие файлов" },
			{ "<leader>w", desc = "Сохранить файл", mode = "n" },
			{ "<leader>ww", desc = "Сохранить и закрыть файл", mode = "n" },
			{ "<leader>wa", desc = "Сохранить все файлы", mode = "n" },
			{ "<leader>wq", desc = "Сохранить все и выйти", mode = "n" },
			{ "<leader>q", desc = "Закрыть без сохранения файл", mode = "n" },
			{ "<leader>qq", desc = "Выйти без сохранения", mode = "n" },
		})

		-- Группа: Файловый менеджер (Neo-tree)
		wk.add({
			{ "<leader>e", group = "Файловый менеджер" },
			{ "<leader>e", desc = "Плавающая панель файлов", mode = "n" },
			{ "<leader>E", desc = "Боковая панель файлов", mode = "n" },
		})

		-- Группа: Буферы (BufferLine)
		wk.add({
			{ "<leader>x", desc = "Выбрать вкладку для закрытия", mode = "n" },
			{ "<c-x>", desc = "Закрыть все вкладки кроме текущей", mode = "n" },
			{ "<Tab>", desc = "Переключиться на следующий буфер", mode = "n" },
			{ "<S-Tab>", desc = "Переключиться на предыдущий буфер", mode = "n" },
		})

		-- Группа: Telescope (Поиск и навигация)
		wk.add({
			{ "<leader>f", group = "Telescope" },
			{ "<leader>ff", desc = "Найти файлы", mode = "n" },
			{ "<leader>fw", desc = "Живой поиск по файлам", mode = "n" },
			{ "<leader>fb", desc = "Буферы", mode = "n" },
		})

		-- Группа: LSP и Диагностика
		wk.add({
			{ "<leader>l", group = "LSP" },
			{ "<leader>ld", desc = "Добавить диагностику в location list", mode = "n" },
			{ "<leader>lD", desc = "Показать диагностику во всплывающем окне", mode = "n" },
			{ "<leader>lr", desc = "Переименовать символ", mode = "n" },
			{ "<leader>la", desc = "Показать действия с кодом", mode = "n" },
			{ "<leader>lf", desc = "Форматировать документ", mode = "n" },
			{ "[d", desc = "Перейти к предыдущей диагностике", mode = "n" },
			{ "]d", desc = "Перейти к следующей диагностике", mode = "n" },
		})

		-- Группа: Trouble (Диагностика и символы)
		wk.add({
			{ "<leader>t", group = "Trouble" },
			{ "<leader>t", desc = "Диагностики текущего файла", mode = "n" },
			{ "<leader>tt", desc = "Все диагностики (ошибки, предупреждения)", mode = "n" },
			{ "<leader>cs", desc = "Символы в документе (функции, классы)", mode = "n" },
			{ "<leader>cl", desc = "LSP: определения, ссылки и др.", mode = "n" },
			{ "<leader>tl", desc = "Список локаций (location list)", mode = "n" },
			{ "<leader>tf", desc = "Быстрые исправления (quickfix list)", mode = "n" },
		})

		-- Группа: Отладка (DAP)
		wk.add({
			{ "<leader>d", group = "Отладка (DAP)" },
			{ "<leader>db", desc = "Поставить/убрать точку останова", mode = "n" },
			{ "<leader>dB", desc = "Точка останова с условием", mode = "n" },
			{ "<leader>dl", desc = "Логическая точка останова", mode = "n" },
			{ "<leader>dr", desc = "Открыть REPL отладчика", mode = "n" },
			{ "<leader>dt", desc = "Остановить отладку", mode = "n" },
			{ "<leader>dx", desc = "Очистить все точки останова", mode = "n" },
			{ "<leader>dp", desc = "Приостановить отладку", mode = "n" },
			{ "<leader>ds", desc = "Информация о сессии отладки", mode = "n" },
			{ "<leader>dC", desc = "Все команды отладки", mode = "n" },
			{ "<leader>dg", desc = "Конфигурации отладки", mode = "n" },
			{ "<leader>dv", desc = "Переменные в области видимости", mode = "n" },
			{ "<leader>df", desc = "Стек вызовов", mode = "n" },
			{ "<F5>", desc = "Продолжить/Старт отладки", mode = "n" },
			{ "<F10>", desc = "Шаг через (не заходя в функцию)", mode = "n" },
			{ "<F11>", desc = "Шаг внутрь функции", mode = "n" },
			{ "<F12>", desc = "Шаг наружу из функции", mode = "n" },
		})

		-- Группа: LSP (дополнительные клавиши)
		wk.add({
			{ "<leader>c", group = "Код (LSP)" },
			{ "<leader>cr", desc = "Переименовать символ (LSP)", mode = "n" },
			{ "<leader>D", desc = "Перейти к определению типа", mode = "n" },
		})

		-- Группа: Терминал (ToggleTerm)
		wk.add({
			{ "<leader>h", desc = "Запустить Python скрипт в float терминале", mode = "n" },
			{ "<c-\\>", desc = "Открыть/закрыть терминал", mode = "n" },
		})

		-- Группа: Git (Fugitive/Flog)
		wk.add({
			{ "<leader>g", group = "Git" },
		})

		-- Группа: Which-Key
		wk.add({
			{ "<leader>k", desc = "Показать клавиши (which-key)", mode = "n" },
		})

		-- Навигация по окнам (без префикса leader)
		wk.add({
			{ "<c-k>", desc = "Перейти к окну выше", mode = "n" },
			{ "<c-j>", desc = "Перейти к окну ниже", mode = "n" },
			{ "<c-h>", desc = "Перейти к окну слева", mode = "n" },
			{ "<c-l>", desc = "Перейти к окну справа", mode = "n" },
		})

		-- Разделение окон
		wk.add({
			{ "|", desc = "Разделить окно вертикально", mode = "n" },
			{ "\\", desc = "Разделить окно горизонтально", mode = "n" },
		})

		-- LSP навигация (не leader)
		wk.add({
			{ "gd", desc = "Перейти к определению", mode = "n" },
			{ "gD", desc = "Перейти к объявлению", mode = "n" },
			{ "gi", desc = "Перейти к реализации", mode = "n" },
			{ "gr", desc = "Показать ссылки", mode = "n" },
			{ "K", desc = "Показать документацию", mode = "n" },
			{ "<C-k>", desc = "Показать справку по сигнатуре", mode = "n" },
		})

		-- Leap (перемещение)
		wk.add({
			{ "s", desc = "Leap forward", mode = { "n", "x", "o" } },
			{ "S", desc = "Leap backward", mode = { "n", "x", "o" } },
			{ "gs", desc = "Leap from windows", mode = { "n", "x", "o" } },
		})

		-- Insert mode
		wk.add({
			{ "jj", desc = "Завершить ввод и выйти в нормальный режим", mode = "i" },
		})

		-- Diagnostics (дополнительные)
		wk.add({
			{ "[d", desc = "Перейти к предыдущей диагностике", mode = "n" },
			{ "]d", desc = "Перейти к следующей диагностике", mode = "n" },
		})
	end,
	keys = {
		{
			"<leader>k",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Показать клавиши (which-key)",
		},
	},
}
