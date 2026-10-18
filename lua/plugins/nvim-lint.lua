-- return {
-- 	{
-- 		"mfussenegger/nvim-lint",
-- 		config = function()
-- 			local lint = require("lint")
--
-- 			-- Все линтеры по типам файлов
-- 			lint.linters_by_ft = {
-- 				python = { "ruff" },
-- 				lua = { "selene" },
-- 				sh = { "shellcheck" },
-- 				typescript = { "eslint" },
-- 				typescriptreact = { "eslint" },
-- 				javascript = { "eslint" },
-- 				javascriptreact = { "eslint" },
-- 			}
--
-- 			-- Настройка Ruff
-- 			lint.linters.ruff = {
-- 				cmd = "ruff",
-- 				args = { "check", "--fix", "-" },
-- 				stdin = true,
-- 			}
--
-- 			-- Безопасная функция линтинга, которая не падает при отсутствии линтеров
-- 			local function safe_lint()
-- 				local current_ft = vim.bo.filetype
-- 				local linters_for_ft = lint.linters_by_ft[current_ft]
--
-- 				if not linters_for_ft then
-- 					return
-- 				end
--
-- 				for _, linter_name in ipairs(linters_for_ft) do
-- 					local linter = lint.linters[linter_name]
-- 					if not linter or not linter.cmd or vim.fn.executable(linter.cmd) == 0 then
-- 						-- Линтер не установлен или не исполняемый — пропускаем
-- 						return
-- 					end
-- 				end
--
-- 				pcall(lint.try_lint, lint)
-- 			end
--
-- 			-- Линтинг только при изменениях
-- 			vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
-- 				callback = safe_lint,
-- 			})
--
-- 			-- Форматирование при сохранении (только для Python)
-- 			vim.api.nvim_create_autocmd({ "BufWritePre" }, {
-- 				pattern = "*.py",
-- 				callback = function()
-- 					pcall(vim.lsp.buf.format, { name = "ruff", async = false })
-- 				end,
-- 			})
-- 		end,
-- 	},
-- }
return {
	-- ==================== MASON: Управление пакетами ====================
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	-- ==================== MASON-LSPCONFIG: LSP серверы ====================
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				"lua_ls",
				"pyright",
				"ruff",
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
		},
	},

	-- ==================== MASON-TOOL-INSTALLER: Линтеры и форматтеры ====================
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = {
				"hadolint", -- линтер Docker
				"shellcheck", -- линтер shell
				"selene", -- линтер Lua
				"stylua", -- форматтер Lua
				"prettier", -- форматтер (JS/TS/CSS/HTML/Markdown)
			},
			auto_update = false,
			run_on_start = true,
		},
	},

	-- ==================== LSP CONFIG: НОВЫЙ API (Neovim 0.11+) ====================
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- ========== RUFF (Python линтер + автофикс) ==========
			vim.lsp.config("ruff", {
				capabilities = capabilities,
				cmd = { "ruff", "server" },
				settings = {
					fixAll = true,
					organizeImports = true,
				},
				on_attach = function(client, bufnr)
					vim.api.nvim_create_autocmd("BufWritePre", {
						buffer = bufnr,
						callback = function()
							vim.lsp.buf.format({ bufnr = bufnr, name = "ruff", async = false })
						end,
					})
				end,
			})

			-- ========== PYRIGHT (Python) ==========
			vim.lsp.config("pyright", {
				capabilities = capabilities,
				settings = {
					python = {
						analysis = {
							typeCheckingMode = "basic",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
						},
					},
				},
			})

			-- ========== LUA_LS ==========
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						telemetry = { enable = false },
					},
				},
			})

			-- ========== RUST_ANALYZER ==========
			vim.lsp.config("rust_analyzer", {
				capabilities = capabilities,
				settings = {
					["rust-analyzer"] = {
						diagnostics = {
							enable = true,
							experimental = { enable = true },
						},
					},
				},
			})

			-- ========== ОСТАЛЬНЫЕ LSP (без спецнастроек) ==========
			local simple_servers = {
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
			}

			for _, server in ipairs(simple_servers) do
				vim.lsp.config(server, { capabilities = capabilities })
			end

			-- ========== ВКЛЮЧЕНИЕ ВСЕХ LSP ==========
			local all_servers = vim.list_extend({ "ruff", "pyright", "lua_ls", "rust_analyzer" }, simple_servers)

			for _, server in ipairs(all_servers) do
				local ok, err = pcall(vim.lsp.enable, server)
				if not ok then
					vim.notify("Failed to enable " .. server .. ": " .. err, vim.log.levels.WARN)
				end
			end

			-- ========== ДИАГНОСТИКА ==========
			vim.diagnostic.config({
				virtual_text = true,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.INFO] = " ",
						[vim.diagnostic.severity.HINT] = " ",
					},
				},
				update_in_insert = false,
				underline = true,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "always",
				},
			})

			-- ========== ГЛОБАЛЬНЫЕ MAPPINGS ДИАГНОСТИКИ ==========
			vim.keymap.set("n", "<leader>lD", vim.diagnostic.open_float, { desc = "Диагностика (float)" })
			vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Предыдущая ошибка" })
			vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Следующая ошибка" })
			vim.keymap.set("n", "<leader>ld", vim.diagnostic.setloclist, { desc = "Ошибки в location list" })

			-- ========== LSP KEYMAPS ==========
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local bufnr = args.buf
					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
					end

					map("n", "gD", vim.lsp.buf.declaration, "Перейти к объявлению")
					map("n", "gd", vim.lsp.buf.definition, "Перейти к определению")
					map("n", "K", vim.lsp.buf.hover, "Документация")
					map("n", "gi", vim.lsp.buf.implementation, "Перейти к реализации")
					map("n", "<C-k>", vim.lsp.buf.signature_help, "Сигнатура")
					map("n", "<Leader>lr", vim.lsp.buf.rename, "Переименовать")
					map({ "n", "v" }, "<Leader>la", vim.lsp.buf.code_action, "Code actions")
					map("n", "gr", vim.lsp.buf.references, "Ссылки")
					map("n", "<Leader>D", vim.lsp.buf.type_definition, "Определение типа")
					map("n", "<Leader>lf", function()
						vim.lsp.buf.format({ async = true })
					end, "Форматировать")
				end,
			})
		end,
	},

	-- ==================== NVIM-LINT: Линтеры (hadolint, shellcheck, selene) ====================
	{
		"mfussenegger/nvim-lint",
		config = function()
			local lint = require("lint")

			lint.linters_by_ft = {
				dockerfile = { "hadolint" }, -- Docker (ДОБАВЛЕНО!)
				python = { "ruff" },
				lua = { "selene" },
				sh = { "shellcheck" },
				typescript = { "eslint" },
				typescriptreact = { "eslint" },
				javascript = { "eslint" },
				javascriptreact = { "eslint" },
			}

			-- Ручная конфигурация ruff (если не используется LSP-версия)
			lint.linters.ruff = {
				cmd = "ruff",
				args = { "check", "-" },
				stdin = true,
			}

			local function safe_lint()
				local ft = vim.bo.filetype
				local linters = lint.linters_by_ft[ft]
				if not linters then
					return
				end
				for _, name in ipairs(linters) do
					local linter = lint.linters[name]
					if not linter or not linter.cmd or vim.fn.executable(linter.cmd) == 0 then
						return
					end
				end
				pcall(lint.try_lint, lint)
			end

			vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
				callback = safe_lint,
			})
		end,
	},
}
