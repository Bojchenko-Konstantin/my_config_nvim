-- return {
-- 	{
-- 		"neovim/nvim-lspconfig",
-- 		dependencies = {
-- 			"williamboman/mason.nvim",
-- 			"williamboman/mason-lspconfig.nvim",
-- 			"hrsh7th/cmp-nvim-lsp",
-- 		},
-- 		config = function()
-- 			-- Настройка Mason для управления LSP-серверами
-- 			require("mason").setup()
-- 			require("mason-lspconfig").setup({
-- 				ensure_installed = {
-- 					"lua_ls",
-- 					"pyright",
-- 					"ts_ls",
-- 					"eslint",
-- 					"html",
-- 					"cssls",
-- 					"jsonls",
-- 					"emmet_ls",
-- 					"tailwindcss",
-- 					"marksman",
-- 					"dockerls",
-- 					"prismals",
-- 					"rust_analyzer",
-- 				},
-- 			})
--
-- 			-- Настройка виртуального текста для диагностики
-- 			vim.diagnostic.config({
-- 				virtual_text = true, -- Показывать текст ошибок рядом с кодом
-- 				signs = true, -- Показывать значки на полях
-- 				update_in_insert = false, -- Не обновлять диагностику в режиме вставки
-- 				underline = true, -- Подчеркивать проблемные места
-- 				severity_sort = true, -- Сортировать по важности
-- 				float = { -- Настройки для плавающего окна
-- 					border = "rounded",
-- 					source = "always",
-- 					header = "",
-- 					prefix = "",
-- 				},
-- 			})
--
-- 			-- Значки для диагностики
-- 			local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
-- 			for type, icon in pairs(signs) do
-- 				local hl = "DiagnosticSign" .. type
-- 				vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
-- 			end
--
-- 			-- Установка возможностей клиента для автодополнения
-- 			local capabilities = vim.lsp.protocol.make_client_capabilities()
-- 			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
--
-- 			-- Инициализация конфигураций LSP
-- 			require("lspconfig")
--
-- 			-- Включение LSP серверов через новый API
-- 			vim.lsp.enable("lua_ls")
-- 			vim.lsp.enable("pyright") -- Python
-- 			vim.lsp.enable("ts_ls") -- TypeScript/JavaScript (заменяет tsserver)
-- 			vim.lsp.enable("eslint") -- ESLint
-- 			vim.lsp.enable("html") -- HTML
-- 			vim.lsp.enable("cssls") -- CSS
-- 			vim.lsp.enable("jsonls") -- JSON
-- 			vim.lsp.enable("emmet_ls") -- Emmet
-- 			vim.lsp.enable("tailwindcss") -- Tailwind CSS
-- 			vim.lsp.enable("marksman") -- Markdown
-- 			vim.lsp.enable("dockerls") -- Docker
-- 			vim.lsp.enable("prismals") -- Prisma
-- 			vim.lsp.enable("golangci_lint_ls") -- Go
--
-- 			-- Специальная настройка для Rust через новый API
-- 			vim.lsp.config("rust_analyzer", {
-- 				capabilities = capabilities,
-- 				settings = {
-- 					["rust-analyzer"] = {
-- 						diagnostics = {
-- 							enable = true,
-- 							experimental = {
-- 								enable = true,
-- 							},
-- 						},
-- 					},
-- 				},
-- 			})
-- 			vim.lsp.enable("rust_analyzer")
--
-- 			-- Глобальные mappings для диагностики
-- 			vim.keymap.set(
-- 				"n",
-- 				"<leader>lD",
-- 				vim.diagnostic.open_float,
-- 				{ desc = "Показать диагностику во всплывающем окне" }
-- 			)
-- 			vim.keymap.set(
-- 				"n",
-- 				"[d",
-- 				vim.diagnostic.goto_prev,
-- 				{ desc = "Перейти к предыдущей диагностике" }
-- 			)
-- 			vim.keymap.set(
-- 				"n",
-- 				"]d",
-- 				vim.diagnostic.goto_next,
-- 				{ desc = "Перейти к следующей диагностике" }
-- 			)
-- 			vim.keymap.set(
-- 				"n",
-- 				"<leader>ld",
-- 				vim.diagnostic.setloclist,
-- 				{ desc = "Добавить диагностику в location list" }
-- 			)
--
-- 			-- Mappings после подключения LSP к буферу
-- 			vim.api.nvim_create_autocmd("LspAttach", {
-- 				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
-- 				callback = function(ev)
-- 					-- Включение автодополнения по <c-x><c-o>
-- 					vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
--
-- 					-- Навигация
-- 					vim.keymap.set(
-- 						"n",
-- 						"gD",
-- 						vim.lsp.buf.declaration,
-- 						{ buffer = ev.buf, desc = "Перейти к объявлению" }
-- 					)
-- 					vim.keymap.set(
-- 						"n",
-- 						"gd",
-- 						vim.lsp.buf.definition,
-- 						{ buffer = ev.buf, desc = "Перейти к определению" }
-- 					)
-- 					vim.keymap.set(
-- 						"n",
-- 						"K",
-- 						vim.lsp.buf.hover,
-- 						{ buffer = ev.buf, desc = "Показать документацию" }
-- 					)
-- 					vim.keymap.set(
-- 						"n",
-- 						"gi",
-- 						vim.lsp.buf.implementation,
-- 						{ buffer = ev.buf, desc = "Перейти к реализации" }
-- 					)
-- 					vim.keymap.set(
-- 						"n",
-- 						"<C-k>",
-- 						vim.lsp.buf.signature_help,
-- 						{ buffer = ev.buf, desc = "Показать справку по сигнатуре" }
-- 					)
--
-- 					-- Рефакторинг
-- 					vim.keymap.set(
-- 						"n",
-- 						"<Leader>lr",
-- 						vim.lsp.buf.rename,
-- 						{ buffer = ev.buf, desc = "Переименовать символ" }
-- 					)
-- 					vim.keymap.set(
-- 						{ "n", "v" },
-- 						"<Leader>la",
-- 						vim.lsp.buf.code_action,
-- 						{ buffer = ev.buf, desc = "Показать действия с кодом" }
-- 					)
--
-- 					-- Форматирование
-- 					vim.keymap.set("n", "<Leader>lf", function()
-- 						vim.lsp.buf.format({ async = true })
-- 					end, { buffer = ev.buf, desc = "Форматировать документ" })
--
-- 					-- Дополнительные mappings
-- 					vim.keymap.set(
-- 						"n",
-- 						"gr",
-- 						vim.lsp.buf.references,
-- 						{ buffer = ev.buf, desc = "Показать ссылки" }
-- 					)
-- 					vim.keymap.set(
-- 						"n",
-- 						"<Leader>D",
-- 						vim.lsp.buf.type_definition,
-- 						{ buffer = ev.buf, desc = "Перейти к определению типа" }
-- 					)
-- 				end,
-- 			})
-- 		end,
-- 	},
-- }

return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			-- Настройка Mason для управления LSP-серверами
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"pyright",
					"ts_ls",
					"eslint",
					"html",
					"cssls",
					"jsonls",
					"emmet_ls",
					"tailwindcss",
					"marksman",
					"dockerls",
					"prismals",
					"rust_analyzer",
				},
			})

			-- Настройка диагностики и значков (НОВЫЙ ПРАВИЛЬНЫЙ СПОСОБ)
			vim.diagnostic.config({
				virtual_text = true, -- Показывать текст ошибок рядом с кодом
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ", -- Красный крестик для ошибок
						[vim.diagnostic.severity.WARN] = " ", -- Желтый треугольник для предупреждений
						[vim.diagnostic.severity.INFO] = " ", -- Информация
						[vim.diagnostic.severity.HINT] = " ", -- Подсказка
					},
				},
				update_in_insert = false, -- Не обновлять диагностику в режиме вставки
				underline = true, -- Подчеркивать проблемные места
				severity_sort = true, -- Сортировать по важности
				float = { -- Настройки для плавающего окна
					border = "rounded",
					source = "always",
					header = "",
					prefix = "",
				},
			})

			-- Установка возможностей клиента для автодополнения
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

			-- Инициализация конфигураций LSP
			require("lspconfig")

			-- Включение LSP серверов через новый API
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("pyright") -- Python
			vim.lsp.enable("ts_ls") -- TypeScript/JavaScript (заменяет tsserver)
			vim.lsp.enable("eslint") -- ESLint
			vim.lsp.enable("html") -- HTML
			vim.lsp.enable("cssls") -- CSS
			vim.lsp.enable("jsonls") -- JSON
			vim.lsp.enable("emmet_ls") -- Emmet
			vim.lsp.enable("tailwindcss") -- Tailwind CSS
			vim.lsp.enable("marksman") -- Markdown
			vim.lsp.enable("dockerls") -- Docker
			vim.lsp.enable("prismals") -- Prisma
			vim.lsp.enable("golangci_lint_ls") -- Go

			-- Специальная настройка для Rust через новый API
			vim.lsp.config("rust_analyzer", {
				capabilities = capabilities,
				settings = {
					["rust-analyzer"] = {
						diagnostics = {
							enable = true,
							experimental = {
								enable = true,
							},
						},
					},
				},
			})
			vim.lsp.enable("rust_analyzer")

			-- Глобальные mappings для диагностики
			vim.keymap.set(
				"n",
				"<leader>lD",
				vim.diagnostic.open_float,
				{ desc = "Показать диагностику во всплывающем окне" }
			)
			vim.keymap.set(
				"n",
				"[d",
				vim.diagnostic.goto_prev,
				{ desc = "Перейти к предыдущей диагностике" }
			)
			vim.keymap.set(
				"n",
				"]d",
				vim.diagnostic.goto_next,
				{ desc = "Перейти к следующей диагностике" }
			)
			vim.keymap.set(
				"n",
				"<leader>ld",
				vim.diagnostic.setloclist,
				{ desc = "Добавить диагностику в location list" }
			)

			-- Mappings после подключения LSP к буферу
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					-- Включение автодополнения по <c-x><c-o>
					vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

					-- Навигация
					vim.keymap.set(
						"n",
						"gD",
						vim.lsp.buf.declaration,
						{ buffer = ev.buf, desc = "Перейти к объявлению" }
					)
					vim.keymap.set(
						"n",
						"gd",
						vim.lsp.buf.definition,
						{ buffer = ev.buf, desc = "Перейти к определению" }
					)
					vim.keymap.set(
						"n",
						"K",
						vim.lsp.buf.hover,
						{ buffer = ev.buf, desc = "Показать документацию" }
					)
					vim.keymap.set(
						"n",
						"gi",
						vim.lsp.buf.implementation,
						{ buffer = ev.buf, desc = "Перейти к реализации" }
					)
					vim.keymap.set(
						"n",
						"<C-k>",
						vim.lsp.buf.signature_help,
						{ buffer = ev.buf, desc = "Показать справку по сигнатуре" }
					)

					-- Рефакторинг
					vim.keymap.set(
						"n",
						"<Leader>lr",
						vim.lsp.buf.rename,
						{ buffer = ev.buf, desc = "Переименовать символ" }
					)
					vim.keymap.set(
						{ "n", "v" },
						"<Leader>la",
						vim.lsp.buf.code_action,
						{ buffer = ev.buf, desc = "Показать действия с кодом" }
					)

					-- Форматирование
					vim.keymap.set("n", "<Leader>lf", function()
						vim.lsp.buf.format({ async = true })
					end, { buffer = ev.buf, desc = "Форматировать документ" })

					-- Дополнительные mappings
					vim.keymap.set(
						"n",
						"gr",
						vim.lsp.buf.references,
						{ buffer = ev.buf, desc = "Показать ссылки" }
					)
					vim.keymap.set(
						"n",
						"<Leader>D",
						vim.lsp.buf.type_definition,
						{ buffer = ev.buf, desc = "Перейти к определению типа" }
					)
				end,
			})
		end,
	},
}
