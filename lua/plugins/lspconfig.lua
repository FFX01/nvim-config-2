return {
	"neovim/nvim-lspconfig",
	config = function()
		vim.opt.signcolumn = "yes"

		local lspconfig_defaults = require("lspconfig").util.default_config

		lspconfig_defaults.capabilities = vim.tbl_deep_extend(
			"force",
			lspconfig_defaults.capabilities,
			require("cmp_nvim_lsp").default_capabilities()
		)

		vim.api.nvim_create_autocmd("LspAttach", {
			desc = "LSP actions",
			callback = function(event)
				local opts = { buffer = event.buf }

				vim.keymap.set("n", "K", "<cmd>lua vim.lsp.buf.hover()<cr>", opts)
				vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<cr>", opts)
				vim.keymap.set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<cr>", opts)
				vim.keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<cr>", opts)
				vim.keymap.set("n", "go", "<cmd>lua vim.lsp.buf.type_definition()<cr>", opts)
				vim.keymap.set("n", "<leader>ss", "<cmd>FzfLua lsp_document_symbols<cr>", opts)
				vim.keymap.set("n", "gs", "<cmd>lua vim.lsp.buf.signature_help()<cr>", opts)
				vim.keymap.set("n", "<F2>", "<cmd>lua vim.lsp.buf.rename()<cr>", opts)
				vim.keymap.set("n", "<F4>", "<cmd>lua vim.lsp.buf.code_action()<cr>", opts)
				vim.keymap.set("n", "<leader>fi", "<cmd>lua vim.lsp.buf.format()<cr>", opts)
			end,
		})

		vim.lsp.config("zuban", {})

		-- vim.lsp.config("pylsp", {
		-- 	settings = {
		-- 		pylsp = {
		-- 			plugins = {
		-- 				black = { enabled = false },
		-- 				flake8 = { enabled = false },
		-- 				autopep8 = { enabled = false },
		-- 				pycodestyle = { enabled = false },
		-- 				pyflakes = { enabled = false },
		-- 				pylint = { enabled = false },
		-- 				pylsp_mypy = {
		-- 					enabled = true,
		-- 					dmypy = true,
		-- 					report_progress = true,
		-- 				},
		-- 				mccabe = { enabled = false },
		-- 				ruff = { enabled = true, format = { "I" } },
		-- 				jedi_completion = {
		-- 					resolve_at_most = 10,
		-- 				},
		-- 			},
		-- 		},
		-- 	},
		-- })

		vim.lsp.config("ty", {
			settings = {
				ty = {
					completions = {
						autoImport = false,
					},
				},
			},
		})

		vim.lsp.config("ts_ls", {
			filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
			init_options = {
				plugins = {},
			},
		})

		-- require("lspconfig").volar.setup({
		-- 	init_options = {
		-- 		vue = {
		-- 			hybridMode = false,
		-- 		},
		-- 	},
		-- })

		local basic_servers = { "html", "cssls" }
		for _, s in ipairs(basic_servers) do
			vim.lsp.config(s, {})
		end

		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = {
						-- Tell the language server which version of Lua you're using
						-- (most likely LuaJIT in the case of Neovim)
						version = "LuaJIT",
					},
					diagnostics = {
						-- Get the language server to recognize the `vim` global
						globals = {
							"vim",
							"require",
						},
					},
					workspace = {
						-- Make the server aware of Neovim runtime files
						library = vim.api.nvim_get_runtime_file("", true),
					},
					-- Do not send telemetry data containing a randomized but unique identifier
					telemetry = {
						enable = false,
					},
				},
			},
		})

		vim.lsp.config("clangd", {
			cmd = { "/opt/homebrew/opt/llvm/bin/clangd" },
		})

		vim.lsp.config("zls", {})
		vim.lsp.enable({
			"zuban",
			"ts_ls",
			"html",
			"cssls",
			"lua_ls",
			"clangd",
			"zls",
			"gopls",
			"templ",
			"nixd",
		})

		-- local configs = require("lspconfig.configs")
		-- if not configs.ty_lsp then
		-- 	configs.ty_lsp = {
		-- 		default_config = {
		-- 			cmd = { "ty", "server" },
		-- 			root_dir = require("lspconfig").util.root_pattern(".git"),
		-- 			filetypes = { "python" },
		-- 		},
		-- 	}
		-- end
		--
		-- require("lspconfig").ty_lsp.setup({})
		--

		-- require("lspconfig").basedpyright.setup({
		-- 	basedpyright = {
		-- 		analysis = {
		-- 			diagnosticMode = "openFilesOnly",
		-- 		},
		-- 	},
		-- })
	end,
}
