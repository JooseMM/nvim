-- Global vim type
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
		},
	},
})

-- Find
if vim.fn.executable("rg") == 1 then
	vim.opt.grepprg = "rg --vimgrep --smart-case"
	vim.opt.grepformat = "%f:%l:%c:%m"
end

-- Search current directory and all subdirectories
vim.opt.path:append("**")

-- Skip heavy or generated directories during completion/search
vim.opt.wildignore:append("*/node_modules/*")
vim.opt.wildignore:append("*/.git/*")
vim.opt.wildignore:append("*/dist/*")
vim.opt.wildignore:append("*/build/*")
vim.opt.wildignore:append("*/target/*")

-- Show a completion menu and complete longest match first, then cycle matches
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"

-- Optional: let :find match files without typing common extensions
vim.opt.suffixesadd:append(".lua")
vim.opt.suffixesadd:append(".ts")
vim.opt.suffixesadd:append(".tsx")
vim.opt.suffixesadd:append(".js")
vim.opt.suffixesadd:append(".rs")

-- UI
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.shiftwidth = 4
vim.o.laststatus = 3

-- Use PowerShell as default shell if on Windows
if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
	vim.o.shell = "pwsh"
	vim.o.shellcmdflag =
		"-NoLogo -ExecutionPolicy RemoteSigned -Command . 'C:\\Users\\jose.moreno\\Documents\\PowerShell\\Microsoft.PowerShell_profile.ps1'"
	vim.o.shellredir = "2>&1 | Out-File -Encoding UTF8 %s"
	vim.o.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
	vim.o.shellquote = ""
	vim.o.shellxquote = ""
end
