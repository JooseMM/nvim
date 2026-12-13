require("keymaps")
require("configuration")
require("core")
require("utils.toggle_terminal")
require("ibl").setup()

-- Use PowerShell as default shell if on Windows
if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
	vim.o.shell = "pwsh.exe -NoLogo"
end
