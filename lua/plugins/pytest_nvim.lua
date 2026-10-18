return {
	-- Основной плагин для запуска pytest
	{
		"richardhapb/pytest.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter", -- Обязательно для парсинга Python кода
		},

		-- Настройки плагина
		opts = {
			-- === ОСНОВНЫЕ НАСТРОЙКИ ===

			-- Путь к интерпретатору Python (можно указать конкретный, например .venv/bin/python)
			python_path = "python3", -- Или "python", или полный путь к venv

			-- Глобальные аргументы для pytest
			args = {
				"--no-header", -- Убирает заголовок (чище вывод)
				"--tb=short", -- Короткий traceback для ошибок
				"--strict-markers", -- Проверяет правильность маркеров
				"-v", -- Подробный вывод тестов
				"--color=yes", -- Цветной вывод в терминале
			},

			-- === НАСТРОЙКИ ОКНА ВЫВОДА ===
			output_window = {
				direction = "horizontal", -- 'horizontal' или 'vertical'
				split = "below", -- 'below', 'above', 'left', 'right'
				size = 15, -- Высота (для horizontal) или ширина (для vertical)
				auto_close = true, -- Закрывать окно после успешного прохождения тестов
				enter = false, -- Не переходить автоматически в окно вывода
			},

			-- === НАСТРОЙКИ UI ===
			ui = {
				enabled = true, -- Включаем встроенный интерфейс
				icons = {
					passed = "✓", -- Пройденные тесты
					failed = "✗", -- Упавшие тесты
					skipped = "○", -- Пропущенные тесты
					error = "⚠", -- Ошибки выполнения
					running = "⟳", -- Выполняющиеся тесты
				},
				signcolumn = true, -- Показывать статус в левой колонке
			},

			-- === ДОПОЛНИТЕЛЬНЫЕ НАСТРОЙКИ ===
			auto_start = false, -- Не запускать тесты автоматически при старте
			test_keywords = { "test", "Test" }, -- Ключевые слова для поиска тестов
			test_directories = { "tests", "test", "testing" }, -- Папки с тестами

			-- === DJANGO (опционально) ===
			django = {
				enabled = false, -- Включить для Django проектов
				-- settings_module = "myproject.settings",  -- Укажите настройки Django
			},

			-- === DOCKER (опционально) ===
			docker = {
				enabled = false, -- Включить для Docker
				-- command = "docker exec -it container_name pytest",
			},
		},

		-- Инициализация treesitter и плагина
		config = function(_, opts)
			-- Настройка treesitter (обязательно для работы плагина)
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"python", -- Для парсинга Python кода
					"xml", -- Для обработки pytest отчетов
					"bash", -- Для выполнения shell команд
				},
				auto_install = true, -- Автоматически устанавливать недостающие парсеры
				highlight = {
					enable = true, -- Включаем подсветку синтаксиса
				},
			})

			-- Запуск pytest плагина с нашими настройками
			require("pytest").setup(opts)
		end,

		-- ВАЖНО: Клавиатурные привязки ОТСУТСТВУЮТ по вашему запросу.
		-- Ниже приведен СПИСОК ДОСТУПНЫХ КОМАНД, которые можно использовать:
		--
		-- :Pytest          - Запустить тесты (в зависимости от контекста)
		-- :Pytest file     - Запустить тесты в текущем файле
		-- :Pytest class    - Запустить тесты текущего класса (позиция курсора внутри класса)
		-- :Pytest method   - Запустить конкретный тест (позиция курсора внутри теста)
		-- :Pytest project  - Запустить все тесты в проекте
		-- :Pytest last     - Перезапустить последние запущенные тесты
		-- :Pytest failed   - Запустить только упавшие тесты (требуется --lf в args)
		--
		-- :PytestAttach    - Включить автоматический запуск тестов при сохранении файла
		-- :PytestDetach    - Отключить автоматический запуск
		--
		-- :PytestOutput    - Показать/скрыть окно с выводом pytest
		-- :PytestUI        - Открыть встроенный интерфейс со списком тестов
		--
		-- :Pytest -k pattern     - Запустить тесты по ключевому слову
		-- :Pytest -m marker      - Запустить тесты с определенным маркером
		-- :Pytest -vv            - Запустить с максимальной детализацией
		-- :Pytest --pdb          - Запустить с отладчиком (остановка при ошибке)
		-- :Pytest --lf           - Запустить только упавшие тесты
		-- :Pytest --ff           - Запустить сначала упавшие, потом остальные
		--
		-- Рекомендуемые сочетания клавиш (можно добавить в вашу конфигурацию):
		vim.keymap.set("n", "<leader>tr", ":Pytest<CR>", { desc = "Run pytest" }),
		--   vim.keymap.set('n', '<leader>tf', ':Pytest file<CR>', { desc = 'Run file tests' })
		--   vim.keymap.set('n', '<leader>tm', ':Pytest method<CR>', { desc = 'Run test method' })
		--   vim.keymap.set('n', '<leader>ta', ':PytestAttach<CR>', { desc = 'Auto-run on save' })
		--   vim.keymap.set('n', '<leader>to', ':PytestOutput<CR>', { desc = 'Toggle output' })
		--   vim.keymap.set('n', '<leader>tr', ':Pytest last<CR>', { desc = 'Rerun last tests' })
	},

	-- Опционально: автоматическое определение виртуального окружения
	{
		"richardhapb/pytest.nvim",
		opts = function()
			-- Функция для поиска виртуального окружения в текущей директории
			local function find_venv()
				local cwd = vim.fn.getcwd()
				local venv_paths = {
					cwd .. "/.venv/bin/python",
					cwd .. "/venv/bin/python",
					cwd .. "/env/bin/python",
					cwd .. "/.env/bin/python",
				}

				for _, path in ipairs(venv_paths) do
					if vim.fn.filereadable(path) == 1 then
						return path
					end
				end
				return nil
			end

			local venv = find_venv()
			if venv then
				return { python_path = venv }
			end
			return {}
		end,
	},
}
