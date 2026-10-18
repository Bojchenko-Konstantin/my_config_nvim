return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		config = true,
		config = function()
			require("toggleterm").setup({
				open_mapping = [[<c-\>]],
				direction = "float",
				close_on_exit = false,
				float_opts = {
					border = "curved",
					width = function()
						return math.floor(vim.o.columns * 0.9)
					end,
					height = function()
						return math.floor(vim.o.lines * 0.8)
					end,
				},
			})

			function _G.set_terminal_keymaps()
				local opts = { buffer = 0 }
				vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
				vim.keymap.set("t", "jj", [[<C-\><C-n>]], opts)
				vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
				vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
				vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
				vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
				vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], opts)

				-- Дополнительные keymaps для нормального режима в терминале
				vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = 0, desc = "Close terminal" })
				vim.keymap.set("n", "<ESC>", "<cmd>close<CR>", { buffer = 0, desc = "Close terminal" })
			end

			-- Функция для запуска Python скрипта
			function _G.run_python_script()
				local current_file = vim.fn.expand("%:p")

				if vim.fn.expand("%:e") ~= "py" then
					print("Not a Python file!")
					return
				end

				-- Автоматическое определение команды Python
				local python_cmd = "python3"
				if vim.fn.executable("python3") == 0 then
					if vim.fn.executable("python") == 1 then
						python_cmd = "python"
					else
						print("Python not found!")
						return
					end
				end

				local Terminal = require("toggleterm.terminal").Terminal

				-- Закрываем предыдущие float терминалы
				local terminals = require("toggleterm.terminal").get_all()
				for _, term in pairs(terminals) do
					if term.direction == "float" and term:is_open() then
						term:close()
					end
				end

				-- Создаем терминал
				local py_term = Terminal:new({
					cmd = python_cmd .. ' -i "' .. current_file .. '"',
					direction = "float",
					close_on_exit = false,
					auto_scroll = true,
					on_open = function(term)
						-- НЕ переходим в insert mode, остаемся в нормальном режиме
						vim.cmd("stopinsert!")
						-- Автоматически переключаемся в нормальный режим
						vim.api.nvim_feedkeys(
							vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true),
							"n",
							false
						)
					end,
				})

				py_term:toggle()
			end

			-- Маппинг для запуска Python скрипта
			vim.keymap.set(
				"n",
				"<leader>h",
				"<cmd>lua run_python_script()<CR>",
				{ noremap = true, silent = true, desc = "Run Python script in float terminal" }
			)

			-- Автокоманда для TermOpen
			vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")
		end,
	},
}
