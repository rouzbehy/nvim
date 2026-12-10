return {
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" }, -- Ensures mason sets up first
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"bashls",
					"clangd",
					"cssls",
					"html",
					"jsonls",
					"marksman",
					"ruff",
					"rust_analyzer", -- MUST use an underscore '_'
					"sqlls",
					"yamlls",
				},
			})
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim", "require" },
						},
					},
				},
			})
			-- Optional: Only required if you need to update the language server settings
			vim.lsp.config("ty", {
				settings = {
					ty = {
						-- ty language server settings go here
					},
				},
			})

			vim.lsp.enable({
				"ty", -- new Astral LSP for Python written in rust
				"lua_ls",
				"bashls",
				"clangd",
				"cssls",
				"html",
				"jsonls",
				"marksman",
				"ruff",
				"rust_analyzer", -- MUST use an underscore '_'
				"sqlls",
				"yamlls",
				"ocamllsp",
			})
		end,
	},
	{
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" }),
	},
	{
		vim.lsp.config("ty", {
			settings = {
				ty = {},
			},
		}),
	},
}
