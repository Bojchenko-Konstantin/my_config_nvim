-- return {
-- 	"nvim-lualine/lualine.nvim",
-- 	config = function()
-- 		-- Функция для получения цвета из текущей темы (как в bufferline)
-- 		local function get_hl(name, attr)
-- 			local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
-- 			if hl[attr] then
-- 				return string.format("#%06x", hl[attr])
-- 			end
-- 			return nil
-- 		end
--
-- 		-- Получаем цвета из текущей темы
-- 		local bg = get_hl("StatusLine", "bg") or "#c8b898"
-- 		local fg = get_hl("StatusLine", "fg") or "#4a2810"
-- 		local bg_alt = get_hl("Normal", "bg") or "#c8b898"
-- 		local fg_dim = get_hl("Comment", "fg") or "#8c7050"
--
-- 		require("lualine").setup({
-- 			options = {
-- 				theme = {
-- 					normal = {
-- 						a = { fg = "#f0e8d8", bg = "#6b5038" }, -- mode (как имя сессии в tmux)
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg, bg = bg },
-- 					},
-- 					insert = {
-- 						a = { fg = "#f0e8d8", bg = "#8c7050" },
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg, bg = bg },
-- 					},
-- 					visual = {
-- 						a = { fg = "#f0e8d8", bg = "#7a6048" },
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg, bg = bg },
-- 					},
-- 					replace = {
-- 						a = { fg = "#f0e8d8", bg = "#d04040" },
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg, bg = bg },
-- 					},
-- 					command = {
-- 						a = { fg = "#f0e8d8", bg = "#4a2810" },
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg, bg = bg },
-- 					},
-- 					inactive = {
-- 						a = { fg = fg_dim, bg = bg },
-- 						b = { fg = fg_dim, bg = bg },
-- 						c = { fg = fg_dim, bg = bg },
-- 					},
-- 				},
-- 			},
-- 			sections = {
-- 				lualine_a = { "mode" },
-- 				lualine_b = { "branch", "diff", "diagnostics" },
-- 				lualine_c = { "filename" },
-- 				lualine_x = {
-- 					function()
-- 						return require("pytest-runner.lualine").pytest_status()
-- 					end,
-- 					"encoding",
-- 					"fileformat",
-- 					"filetype",
-- 				},
-- 				lualine_y = { "progress" },
-- 				lualine_z = { "location" },
-- 			},
-- 		})
-- 	end,
-- }
--
return {
	"nvim-lualine/lualine.nvim",
	config = function()
		-- Функция для получения цвета из текущей темы (как в bufferline)
		local function get_hl(name, attr)
			local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
			if hl[attr] then
				return string.format("#%06x", hl[attr])
			end
			return nil
		end

		-- Получаем цвета из текущей темы
		local bg = get_hl("StatusLine", "bg") or "#c8b898"
		local fg = get_hl("StatusLine", "fg") or "#4a2810"
		local bg_alt = get_hl("Normal", "bg") or "#c8b898"
		local fg_dim = get_hl("Comment", "fg") or "#8c7050"

		-- Функция для получения статуса pytest
		local function get_pytest_status()
			-- Проверяем, загружен ли плагин pytest
			local ok, pytest = pcall(require, "pytest")
			if not ok then
				return "" -- Плагин не загружен
			end

			-- Пытаемся получить статус тестов
			local status = pytest.get_status()
			if not status then
				return ""
			end

			-- Если тесты запущены
			if status.running then
				return " Running..."
			end

			-- Если есть результаты последнего запуска
			if status.last_result then
				local passed = status.last_result.passed or 0
				local failed = status.last_result.failed or 0
				local skipped = status.last_result.skipped or 0

				-- Формируем строку статуса
				local result_parts = {}
				if passed > 0 then
					table.insert(result_parts, string.format("✓%d", passed))
				end
				if failed > 0 then
					table.insert(result_parts, string.format("✗%d", failed))
				end
				if skipped > 0 then
					table.insert(result_parts, string.format("○%d", skipped))
				end

				if #result_parts > 0 then
					return " " .. table.concat(result_parts, " ")
				end
			end

			-- Если есть сообщение об ошибке
			if status.error then
				return " ⚠ Error"
			end

			return "" -- Просто иконка pytest
		end

		-- Активные LSP-серверы текущего буфера (pyright, ruff и т.п.).
		local function lsp_clients()
			local clients = vim.lsp.get_clients({ bufnr = 0 })
			if #clients == 0 then
				return ""
			end
			local names = {}
			for _, c in ipairs(clients) do
				names[#names + 1] = c.name
			end
			return " " .. table.concat(names, ",")
		end

		-- Имя активного Python-окружения (venv / conda). Показываем только для python.
		local function python_venv()
			if vim.bo.filetype ~= "python" then
				return ""
			end
			local v = os.getenv("VIRTUAL_ENV") or os.getenv("CONDA_DEFAULT_ENV")
			if not v or v == "" then
				return ""
			end
			return " " .. vim.fn.fnamemodify(v, ":t")
		end

		-- Имя функции/класса под курсором (treesitter, без доп. плагинов).
		local function ts_context()
			local ok, node = pcall(vim.treesitter.get_node)
			if not ok or not node then
				return ""
			end
			local wanted = {
				function_definition = true,
				function_declaration = true,
				method_definition = true,
				method_declaration = true,
				class_definition = true,
				class_declaration = true,
				arrow_function = true,
			}
			while node do
				if wanted[node:type()] then
					for child in node:iter_children() do
						local t = child:type()
						if t == "identifier" or t == "name" or t == "property_identifier" then
							return "  " .. vim.treesitter.get_node_text(child, 0)
						end
					end
				end
				node = node:parent()
			end
			return ""
		end

		-- Прежняя кастомная (oldbook-овая) тема статусбара сохранена в закомментированном
		-- блоке в начале файла. Теперь используем "auto": lualine сам подстраивает цвета
		-- статусбара под активную цветовую схему и переключается вместе с ней.
		require("lualine").setup({
			options = {
				theme = "auto",
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = {
					"filename",
					{ ts_context, color = { gui = "italic" } }, -- функция/класс под курсором
				},
				lualine_x = {
					get_pytest_status, -- Добавляем статус pytest в статусную строку
					{ python_venv, color = { fg = "#98bb6c" } }, -- активное venv (kanagawa green)
					{ lsp_clients, color = { fg = "#7e9cd8" } }, -- активные LSP (kanagawa blue)
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
		})
	end,
}
