require("configuration")
require("core")
require("keymaps")
require("utils.toggle_terminal")
require("ibl").setup()

-- Use PowerShell as default shell
vim.o.shell = "pwsh.exe -NoLogo" -- or "powershell.exe"
