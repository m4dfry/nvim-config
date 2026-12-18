-- Plugin configuration, run in order after config.pack has added the plugins.
-- Each module is a plain script that configures one plugin.
local modules = {
	"nightfox", -- colorscheme first
	"alpha-nvim",
	"lualine",
	"nvim-tree",
	"indent-blankline",
	"which-key",
	"precognition",
	"vim-illuminate",
	"todo-comments",
	"trouble",
	"telescope",
	"nvim-treesitter",
	"mason", -- mason + mason-lspconfig before servers are enabled
	"nvim-lspconfig",
	"none-ls",
	"blink",
	"nvim-java",
	"comment",
	"move",
	"neogen",
	"buffer-closer",
	"rainbow-csv",
	"repl",
	"vim-tmux-navigator",
}

for _, name in ipairs(modules) do
	local ok, err = pcall(require, "plugins." .. name)
	if not ok then
		vim.notify(("Failed to configure %s:\n%s"):format(name, err), vim.log.levels.ERROR)
	end
end
