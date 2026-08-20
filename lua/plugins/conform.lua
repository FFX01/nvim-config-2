return {
	"stevearc/conform.nvim",
	config = function()
		local conform = require("conform")

		conform.setup({
			log_level = vim.log.levels.DEBUG,
			format_on_save = nil,
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_format", "ruff_sort_imports" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				vue = { "prettier" },
				go = { "gofmt", "golines" },
				templ = { "templ" },
				v = { "v_fmt" },
			},
			formatters = {
				ruff_sort_imports = {
					command = "ruff",
					args = { "check", "--select", "I", "--fix", "--exit-zero", "$FILENAME" },
					stdin = false,
				},
				v_fmt = {
					command = "v",
					args = { "fmt", "-w" },
				},
			},
		})

		vim.keymap.set("v", "<leader>fo", conform.format, { desc = "[F]ormat selection" })
		vim.keymap.set("n", "<leader>fo", conform.format, { desc = "[F]ormat selection" })
	end,
}
