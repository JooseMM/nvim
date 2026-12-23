vim.g.mapleader = " "

--copy to sys clipboard
vim.keymap.set("v", "<leader>y", '"+y', {})
vim.keymap.set("n", "<leader>p", '"+p', {})

--Splits
vim.keymap.set("n", "<leader>>", "2<C-w>>", {})
vim.keymap.set("n", "<leader><", "2<C-w><", {})
vim.keymap.set("n", "<leader>+", "2<C-w>+", {})
vim.keymap.set("n", "<leader>-", "2<C-w>-", {})

-- LSP
vim.keymap.set("n", "<leader>a", function()
	vim.lsp.buf.code_action()
end)

vim.keymap.set("n", "<leader>r", function()
	vim.lsp.buf.rename()
end)

-- Oil vim
vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Open Oil file explorer" })

-- Formatting
vim.keymap.set({ "n", "v" }, "<leader>fm", function()
	local conform = require("conform")
	conform.format({
		lsp_fallback = false,
		async = true,
		timeout_ms = 1000,
	})
end, { desc = "Format file or range (in visual mode)" })
