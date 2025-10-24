require("configuration")
require("core")
require("keymaps")
require("utils.toggle_terminal")

-- Use PowerShell as default shell
vim.o.shell = "pwsh.exe" -- or "powershell.exe"
vim.o.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command"
