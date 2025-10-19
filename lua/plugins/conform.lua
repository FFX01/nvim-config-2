return {
	"stevearc/conform.nvim",
	config = function()
		local conform = require("conform")

		conform.setup({
			log_level = vim.log.levels.DEBUG,
			format_on_save = nil,
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_sort_imports", "black" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				vue = { "prettier" },
			},
			formatters = {
				ruff_sort_imports = {
					command = "ruff",
					args = { "check", "--select", "I", "--fix", "--exit-zero", "$FILENAME" },
					stdin = false,
				},
			},
		})

		vim.keymap.set("v", "<leader>fo", conform.format, { desc = "[F]ormat selection" })
		vim.keymap.set("n", "<leader>fo", conform.format, { desc = "[F]ormat selection" })
	end,
}
