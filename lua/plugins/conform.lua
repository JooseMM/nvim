return {
	{
		"stevearc/conform.nvim",
		vent = { "BufReadPre", "BufNewFile" },
		config = function()
			local conform = require("conform")
			conform.setup({
				formatters_by_ft = {
					go = { "golines" },
					lua = { "stylua" },
					css = { "prettier" },
					html = { "prettier" },
					htmlangular = { "prettier" },
					javascript = { "prettier" },
					typescript = { "prettier" },
					typescriptreact = { "prettier" },
					javascriptreact = { "prettier" },
					python = { "black" },
					rust = { "rustfmt" }
				},
				default_format_opts = {
					lsp_format = "never",
				},
			})
		end,
	},
}
