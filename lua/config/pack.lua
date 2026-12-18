-- Plugin list for the built-in plugin manager (:h vim.pack).
-- Exact revisions are pinned in nvim-pack-lock.json (keep it under version control).
-- Update with :packupdate, remove unused plugins with :packdel.

-- Build hooks: must be registered before vim.pack.add() so they also run on first install
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("PackHooks", { clear = true }),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if kind ~= "install" and kind ~= "update" then
			return
		end
		if name == "telescope-fzf-native.nvim" then
			vim.system({ "make" }, { cwd = ev.data.path }):wait()
		end
	end,
})

local gh = function(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	-- Shared libraries
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-tree/nvim-web-devicons"),
	gh("MunifTanjim/nui.nvim"),

	-- UI
	gh("EdenEast/nightfox.nvim"),
	gh("goolord/alpha-nvim"),
	gh("nvim-lualine/lualine.nvim"),
	gh("nvim-tree/nvim-tree.lua"),
	gh("lukas-reineke/indent-blankline.nvim"),
	gh("folke/which-key.nvim"),
	gh("tris203/precognition.nvim"),
	gh("RRethy/vim-illuminate"),
	gh("folke/todo-comments.nvim"),
	gh("folke/trouble.nvim"),

	-- Search
	gh("nvim-telescope/telescope.nvim"),
	gh("nvim-telescope/telescope-fzf-native.nvim"),

	-- Treesitter: stay on the legacy `master` branch (`main` is an incompatible rewrite)
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "master" },

	-- LSP / completion / formatting
	gh("folke/neoconf.nvim"),
	gh("folke/neodev.nvim"),
	gh("williamboman/mason.nvim"),
	gh("williamboman/mason-lspconfig.nvim"),
	gh("neovim/nvim-lspconfig"),
	gh("windwp/nvim-autopairs"),
	gh("nvimtools/none-ls.nvim"),
	gh("rafamadriz/friendly-snippets"),
	-- Tagged releases ship prebuilt fuzzy-matcher binaries
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },

	-- Java (nvim-java dependencies were implicit under lazy.nvim)
	gh("mfussenegger/nvim-dap"),
	{ src = gh("JavaHello/spring-boot.nvim"), version = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0" },
	gh("nvim-java/nvim-java"),

	-- Editing
	gh("numToStr/Comment.nvim"),
	gh("fedepujol/move.nvim"),
	gh("danymat/neogen"),
	gh("psjay/buffer-closer.nvim"),
	gh("cameron-wags/rainbow_csv.nvim"),
	gh("pappasam/nvim-repl"),
	gh("christoomey/vim-tmux-navigator"),
})
