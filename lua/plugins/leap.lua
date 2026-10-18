return {
	url = "https://codeberg.org/andyg/leap.nvim",
	name = "leap.nvim",
	lazy = false,
	opts = {
		case_insensitive = true,
	},
	config = function(_, opts)
		require("leap").setup(opts)
		-- Маппинги вручную вместо add_default_mappings()
		vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap-forward)", { desc = "Leap forward" })
		vim.keymap.set({ "n", "x", "o" }, "S", "<Plug>(leap-backward)", { desc = "Leap backward" })
		vim.keymap.set({ "n", "x", "o" }, "gs", "<Plug>(leap-from-window)", { desc = "Leap from window" })
	end,
}
