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

vim.opt.splitbelow = true

-- terminal stuff:
-- 1. Double-tap Esc to exit Terminal mode into Normal mode
vim.keymap.set("t", "<leader><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
vim.api.nvim_create_autocmd("TermOpen", {
	pattern = "*",
	callback = function(ev)
		vim.keymap.set("n", "<leader><Esc>", "<cmd>bd!<CR>", { buffer = ev.buf, desc = "Close terminal" })
	end,
})

-- 2. Double-tap 't' in Normal mode to open a bottom terminal
vim.keymap.set("n", "tt", ":botright 15split | terminal<CR>i", { desc = "Open bottom terminal" })

vim.api.nvim_create_autocmd("TermOpen", {
	pattern = "*",
	callback = function()
		-- Hide U+200B (zero-width space) characters in terminal buffers
		vim.fn.matchadd("Conceal", "\\%u200b", 10, -1, { conceal = "" })
		vim.opt_local.conceallevel = 2
		vim.opt_local.concealcursor = "nvic"
	end,
})
