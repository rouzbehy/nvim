vim.cmd("set expandtab")
vim.opt["tabstop"] = 4
vim.opt["shiftwidth"] = 4
vim.opt["softtabstop"] = 4
vim.cmd("set number")
vim.g.mapleader = " "
vim.pack.add({
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" }, -- optional
	{ src = "https://github.com/nvim-tree/nvim-tree.lua" },
})

