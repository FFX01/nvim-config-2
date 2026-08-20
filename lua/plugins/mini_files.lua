return {
	"nvim-mini/mini.nvim",
	version = false,
	opts = {
		options = {
			permanent_delete = true,
			use_as_default_file_explorer = true,
		},
		mappings = {
			go_in = "<CR>",
			go_out = "<Tab>",
		},
	},
	config = function(_, opts)
		local files = require("mini.files")
		files.setup(opts)

		-- keymaps
		vim.keymap.set("n", "<leader>oe", function()
			files.open(vim.api.nvim_buf_get_name(0))
		end, { desc = "[O]pen [E]xplorer" })
	end,
}
