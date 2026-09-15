return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			local configs = require("nvim-treesitter.configs")

			configs.setup({
				ensure_installed = {
					"c",
					"lua",
					"vim",
					"vimdoc",
					"query",
					"javascript",
					"json",
					"typescript",
					"go",
					"html",
					"angular",
					"rust",
					"c_sharp",
				},
				sync_install = false,
				highlight = { enable = true },
				indent = { enable = false },
			})
		end,
	},
}
