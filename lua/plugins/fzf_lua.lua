return {
	"ibhagwan/fzf-lua",
	-- optional for icon support
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		-- calling `setup` is optional for customization
		local fzf_lua = require("fzf-lua")
		fzf_lua.setup({
			fzf_colors = true,
			marks = {
				marks = "%a",
			},
		})

		fzf_lua.register_ui_select()

		local map = vim.keymap.set
		map("n", "<leader>ff", fzf_lua.files, { desc = "[F]ind [F]iles" })
		map("n", "<leader>fb", fzf_lua.buffers, { desc = "[F]ind open [B]uffers" })

		map("n", "<leader>sf", fzf_lua.live_grep, { desc = "[S]earch inside [F]iles" })
		map("n", "<leader>sb", fzf_lua.lgrep_curbuf, { desc = "[S]earch in current [B]uffer" })
		map("n", "<leader>sk", fzf_lua.keymaps, { desc = "[S]earch [K]eymaps" })
		map("n", "<leader>sh", fzf_lua.helptags, { desc = "[S]earch [H]elptags" })
		map("n", "<leader>sw", fzf_lua.grep_cword, { desc = "[S]earch [W]ord" })

		map("n", "<leader>ld", fzf_lua.diagnostics_document, { desc = "[L]ist [D]iagnostics in current buffer" })
		map("n", "<leader>lm", fzf_lua.marks, { desc = "[L]ist [M]arks" })

		map("n", "gr", fzf_lua.lsp_finder, { desc = "[G]o to [R]eferences" })

		map("n", "<leader>fr", fzf_lua.resume, { desc = "[F]zf Lua [R]esume" })
	end,
}
