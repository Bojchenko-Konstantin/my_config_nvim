return {
	{
		"mfussenegger/nvim-lint",
		config = function()
			require("lint").linters_by_ft = {
				python = { "ruff" },
				lua = { "selene" }, -- Линтер для Lua
				sh = { "shellcheck" }, -- Линтер для bash/shell
				typescript = { "eslint" },
				typescriptreact = { "eslint" },
				javascript = { "eslint" },
				javascriptreact = { "eslint" },
			}

			-- Настройки для Ruff
			require("lint").linters.ruff = {
				cmd = "ruff",
				args = { "check", "--stdin-filename", "$FILENAME" },
				stdin = true,
			}

			-- Автолинтинг при сохранении и через некоторое время бездействия
			vim.api.nvim_create_autocmd({ "BufWritePost", "TextChanged", "InsertLeave" }, {
				callback = function()
					require("lint").try_lint()
				end,
			})
		end,
	},
}
