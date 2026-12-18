require("mason").setup({
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})

require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "gopls", "pyright" },
	-- jdtls is installed and started by nvim-java, not by mason
	automatic_enable = { exclude = { "jdtls" } },
})
