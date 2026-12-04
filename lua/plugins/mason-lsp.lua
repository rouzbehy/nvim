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
					"pyright",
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
			vim.lsp.enable({
				"lua_ls",
				"bashls",
				"clangd",
				"cssls",
				"html",
				"jsonls",
				"marksman",
				"ruff",
				"pyright",
				"rust_analyzer", -- MUST use an underscore '_'
				"sqlls",
				"yamlls",
				"ocamllsp",
			})
		end,
	},
}
