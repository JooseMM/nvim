return {
	{
		"williamboman/mason.nvim",
		config = function()
			local mason = require("mason")
			mason.setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			local lsp_zero = require("lsp-zero")
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"rust_analyzer",
					"tailwindcss-language-server",
					"docker-compose-language-service",
					"docker-compose-language-service",
					"docker-language-server",
					"html-lsp",
					"lua-language-server",
					"omnisharp",
					"rust-analyzer",
					"sqls",
					"stylua",
					"typescript-language-server",
				},
				handlers = {
					function(server_name)
						require("lspconfig")[server_name].setup({
							on_attach = function(client, bufnr)
								client.server_capabilities.documentFormattingProvider = false
								client.server_capabilities.documentRangeFormattingProvider = false
								lsp_zero.on_attach(client, bufnr)
							end,
						})
					end,
				},
			})
		end,
	},
}
