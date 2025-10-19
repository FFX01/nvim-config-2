return {
	{
		"EvWilson/spelunk.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim", -- For window drawing utilities
			"nvim-telescope/telescope.nvim", -- Optional: for fuzzy search capabilities
			"nvim-treesitter/nvim-treesitter", -- Optional: for showing grammar context
		},
		config = function()
			require("spelunk").setup({
				enable_persist = true,
				base_mappings = {
					toggle = "<leader>bl",
					add = "<leader>bb",
				},
				window_mappings = {
					cursor_up = "<Up>",
					cursor_down = "<Down>",
					help = "?",
				},
			})
		end,
	},
}
