return {
	{
		"stevearc/conform.nvim",
		event = { "BufReadPre", "BufNewFile" },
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
					javascriptsolidjs = { "prettier" },
					typescriptsolidjs = { "prettier" },
					python = { "black" },
					rust = { "rustfmt" },
					cs = { "csharpier" },
				},
				formatters = {
					csharpier = {
						command = "csharpier",
						args = { "format", "$FILENAME" },
						stdin = false,
					},
				},
				default_format_opts = {
					lsp_format = "never",
				},
			})
		end,
	},
}
