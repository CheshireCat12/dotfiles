-- nvim-treesitter `main` branch: no more `nvim-treesitter.configs` / setup modules.
-- Highlighting and indent are enabled per buffer, and parsers are installed on demand
-- (the old `auto_install = true`). Needs the `tree-sitter` CLI to build parsers.
return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false, -- the plugin does not support lazy-loading
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")

			local function enable(buf, lang)
				if not pcall(vim.treesitter.start, buf, lang) then
					return
				end
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
				callback = function(args)
					local lang = vim.treesitter.language.get_lang(args.match)
					if not lang then
						return
					end
					if vim.list_contains(ts.get_installed(), lang) then
						enable(args.buf, lang)
					elseif vim.list_contains(ts.get_available(), lang) then
						ts.install(lang):await(function()
							if vim.api.nvim_buf_is_valid(args.buf) then
								enable(args.buf, lang)
							end
						end)
					end
				end,
			})
		end,
	},
}
