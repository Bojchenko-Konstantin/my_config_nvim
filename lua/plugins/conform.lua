return {
	{
		"stevearc/conform.nvim",
		opts = {},
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					python = { "ruff_format", "ruff_organize_imports" },
					rust = { "rustfmt" },
					javascript = { "prettier" },
					typescript = { "prettier" },
					javascriptreact = { "prettier" },
					typescriptreact = { "prettier" },
				},
				formatters = {
					ruff_format = {
						command = "ruff",
						args = { "format", "--stdin-filename", "$FILENAME" },
						stdin = true,
					},
					ruff_organize_imports = {
						command = "ruff",
						args = { "check", "--select", "I", "--fix", "--stdin-filename", "$FILENAME" },
						stdin = true,
					},
				},
			})

			-- Автоматическое форматирование при сохранении
			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*",
				callback = function(args)
					require("conform").format({
						bufnr = args.buf,
						timeout_ms = 1000, -- Таймаут 1 секунда
					})
				end,
			})
		end,
	},
}
