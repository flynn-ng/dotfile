return {
	"mrcjkb/rustaceanvim",
	version = "^9",
	lazy = false,
	init = function()
		vim.g.rustaceanvim = {
			server = {
				capabilities = function()
					local capabilities = require("blink.cmp").get_lsp_capabilities()
					return capabilities
				end,
				settings = {
					["rust-analyzer"] = {
						files = {
							excludeDirs = { ".cargo", ".rustup", "target" },
						},
						cargo = {
							buildScripts = { enable = true },
						},
						checkOnSave = true,
						check = {
							command = "clippy",
						},
						procMacro = {
							enable = true,
						},
					},
				},
			},
		}
	end,
}
