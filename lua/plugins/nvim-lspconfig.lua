-- nvim-lspconfig only provides server defaults; servers are enabled with the native API
vim.lsp.enable("pyright")
vim.lsp.enable("gopls")
-- jdtls is configured and enabled in plugins/nvim-java.lua (after require("java").setup())
