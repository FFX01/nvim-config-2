return {
	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = {
			{ "nvim-treesitter/nvim-treesitter-context" },
		},
		lazy = false,
		branch = "main",
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")

			-- state tracking for async
			local parsers_loaded = {}
			local parsers_pending = {}
			local parsers_failed = {}

			local ns = vim.api.nvim_create_namespace("treesitter.async")

			local function start(buf, lang)
				local ok = pcall(vim.treesitter.start, buf, lang)
				-- if ok then
				-- 	vim.bo[buf].indentexpr = "v:lua.require'nvim.treesitter'.indentexpr()"
				-- end
				return ok
			end

			--install core parsers after lazy loads plugins
			vim.api.nvim_create_autocmd("User", {
				pattern = "LazyDone",
				once = true,
				callback = function()
					ts.install({
						"bash",
						"go",
						"python",
						"templ",
						"html",
						"javascript",
						"markdown",
						"yaml",
						"toml",
						"json",
						"c",
						"nix",
						"lua",
						"luadoc",
						"make",
						"just",
						"sql",
						"query",
						"css",
						"vim",
						"vimdoc",
						"xml",
						"c",
					}, { max_jobs = 8 })
				end,
			})

			-- decoration provider for async parser loading
			vim.api.nvim_set_decoration_provider(ns, {
				on_start = vim.schedule_wrap(function()
					if #parsers_pending == 0 then
						return false
					end
					for _, data in ipairs(parsers_pending) do
						if vim.api.nvim_buf_is_valid(data.buf) then
							if start(data.buf, data.lang) then
								parsers_loaded[data.lang] = true
							else
								parsers_failed[data.lang] = false
							end
						end
					end
					parsers_pending = {}
				end),
			})

			local group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = ture })

			-- auto install parsers and enable highlighting
			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				desc = "Enable Treesitter highlighting and indentation",
				callback = function(event)
					local lang = vim.treesitter.language.get_lang(event.match) or event.match
					local buf = event.buf

					if parsers_failed[lang] then
						return
					end

					if parsers_loaded[lang] then
						start(buf, lang)
					else
						table.insert(parsers_pending, { buf = buf, lang = lang })
					end

					ts.install({ lang })
				end,
			})
		end,
	},
}
