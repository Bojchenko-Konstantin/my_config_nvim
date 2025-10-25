return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
			"nvim-telescope/telescope-dap.nvim",
			"nvim-neotest/nvim-nio", -- Важная зависимость для dap-ui
		},
		config = function()
			local dap = require("dap")

			-- Основные горячие клавиши для отладки
			vim.keymap.set("n", "<F5>", function()
				dap.continue()
			end, { desc = "Продолжить/Старт отладки" })
			vim.keymap.set("n", "<F10>", function()
				dap.step_over()
			end, { desc = "Шаг через (не заходя в функцию)" })
			vim.keymap.set("n", "<F11>", function()
				dap.step_into()
			end, { desc = "Шаг внутрь функции" })
			vim.keymap.set("n", "<F12>", function()
				dap.step_out()
			end, { desc = "Шаг наружу из функции" })
			vim.keymap.set("n", "<leader>db", function()
				dap.toggle_breakpoint()
			end, { desc = "Поставить/убрать точку останова" })
			vim.keymap.set("n", "<leader>dB", function()
				dap.set_breakpoint(vim.fn.input("Условие точки останова: "))
			end, { desc = "Точка останова с условием" })
			vim.keymap.set("n", "<leader>dl", function()
				dap.set_breakpoint(nil, nil, vim.fn.input("Логическая точка: "))
			end, { desc = "Логическая точка останова" })
			vim.keymap.set("n", "<leader>dr", function()
				dap.repl.open()
			end, { desc = "Открыть REPL отладчика" })
			vim.keymap.set("n", "<leader>dt", function()
				dap.terminate()
			end, { desc = "Остановить отладку" })
			vim.keymap.set("n", "<leader>dx", function()
				dap.clear_breakpoints()
			end, { desc = "Очистить все точки останова" })
			vim.keymap.set("n", "<leader>dp", function()
				dap.pause()
			end, { desc = "Приостановить отладку" })
			vim.keymap.set("n", "<leader>ds", function()
				dap.session()
			end, { desc = "Информация о сессии отладки" })

			-- Настройка DAP UI
			local dapui = require("dapui")
			dapui.setup({
				icons = {
					expanded = "▾",
					collapsed = "▸",
					current_frame = "▸",
				},
				mappings = {
					expand = { "<CR>", "<2-LeftMouse>" },
					open = "o",
					remove = "d",
					edit = "e",
					repl = "r",
					toggle = "t",
				},
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.25 },
							{ id = "breakpoints", size = 0.25 },
							{ id = "stacks", size = 0.25 },
							{ id = "watches", size = 0.25 },
						},
						size = 40,
						position = "left",
					},
					{
						elements = {
							{ id = "repl", size = 0.5 },
							{ id = "console", size = 0.5 },
						},
						size = 10,
						position = "bottom",
					},
				},
				floating = {
					max_height = nil,
					max_width = nil,
					border = "single",
					mappings = {
						close = { "q", "<Esc>" },
					},
				},
			})

			-- Автоматическое открытие/закрытие DAP UI при отладке
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			-- Виртуальный текст для значений переменных при отладке
			require("nvim-dap-virtual-text").setup({
				enabled = true,
				enabled_commands = true,
				highlight_changed_variables = true,
				highlight_new_as_changed = false,
				show_stop_reason = true,
				commented = false,
				only_first_definition = true,
				all_references = false,
				display_callback = function(variable, buf, stackframe, node, options)
					if options.virt_text_pos == "inline" then
						return " = " .. variable.value
					else
						return variable.name .. " = " .. variable.value
					end
				end,
				virt_text_pos = "eol",
			})

			-- Интеграция с Telescope для отладки
			require("telescope").load_extension("dap")

			-- Дополнительные горячие клавиши для Telescope DAP
			vim.keymap.set("n", "<leader>dC", function()
				require("telescope").extensions.dap.commands()
			end, { desc = "Все команды отладки" })
			vim.keymap.set("n", "<leader>dg", function()
				require("telescope").extensions.dap.configurations()
			end, { desc = "Конфигурации отладки" })
			vim.keymap.set("n", "<leader>db", function()
				require("telescope").extensions.dap.list_breakpoints()
			end, { desc = "Список точек останова" })
			vim.keymap.set("n", "<leader>dv", function()
				require("telescope").extensions.dap.variables()
			end, { desc = "Переменные в области видимости" })
			vim.keymap.set("n", "<leader>df", function()
				require("telescope").extensions.dap.frames()
			end, { desc = "Стек вызовов" })

			-- Конфигурации для конкретных языков

			-- Python отладка
			dap.adapters.python = {
				type = "executable",
				command = "python",
				args = { "-m", "debugpy.adapter" },
			}

			dap.configurations.python = {
				{
					type = "python",
					request = "launch",
					name = "Запустить текущий файл",
					program = "${file}",
					pythonPath = function()
						return "python"
					end,
				},
				{
					type = "python",
					request = "attach",
					name = "Присоединиться к отладке",
					connect = {
						port = 5678,
						host = "127.0.0.1",
					},
					pathMappings = {
						{
							localRoot = vim.fn.getcwd(),
							remoteRoot = ".",
						},
					},
				},
			}

			-- JavaScript/TypeScript отладка
			dap.adapters.node2 = {
				type = "executable",
				command = "node",
				args = {
					os.getenv("HOME")
						.. "/.local/share/nvim/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
					"8171",
				},
			}

			dap.configurations.javascript = {
				{
					name = "Запуск текущего файла",
					type = "node2",
					request = "launch",
					program = "${file}",
					cwd = vim.fn.getcwd(),
					sourceMaps = true,
					protocol = "inspector",
					console = "integratedTerminal",
				},
			}

			dap.configurations.typescript = {
				{
					name = "Запуск TypeScript файла",
					type = "node2",
					request = "launch",
					program = "${file}",
					cwd = vim.fn.getcwd(),
					sourceMaps = true,
					protocol = "inspector",
					console = "integratedTerminal",
				},
			}
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	},
	{
		"theHamsta/nvim-dap-virtual-text",
		dependencies = { "mfussenegger/nvim-dap" },
	},
	{
		"nvim-telescope/telescope-dap.nvim",
		dependencies = {
			"nvim-telescope/telescope.nvim",
			"mfussenegger/nvim-dap",
		},
	},
	{
		"nvim-neotest/nvim-nio",
	},
}
