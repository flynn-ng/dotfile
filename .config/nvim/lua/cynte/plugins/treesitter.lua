return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"typescript",
			"tsx",
			"javascript",
			"lua",
			"go",
			"rust",
			"java",
			"python",
			"nix",
			"html",
			"css",
			"jq",
			"yaml",
			"toml",
			"zsh",
			"bash",
			"dockerfile",
			"json",
			"markdown",
			"sql",
		})

		-- the main branch only installs parsers; highlighting has to be started per buffer
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
			callback = function(ev)
				pcall(vim.treesitter.start, ev.buf)
			end,
		})
	end,
}
