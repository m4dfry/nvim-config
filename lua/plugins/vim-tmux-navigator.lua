-- Overrides the plain <C-w>h/j/k/l mappings from config/keymaps.lua
local map = function(lhs, rhs)
	vim.keymap.set("n", lhs, rhs, { silent = true })
end
map("<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>")
map("<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>")
map("<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>")
map("<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>")
map("<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>")
