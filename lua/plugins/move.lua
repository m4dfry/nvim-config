require("move").setup({})

local keymap = vim.keymap
-- Normal Mode
keymap.set("n", "<A-j>", ":MoveLine(1)<CR>", { silent = true, desc = "Move Line Up" })
keymap.set("n", "<A-k>", ":MoveLine(-1)<CR>", { silent = true, desc = "Move Line Down" })
-- Visual Mode
keymap.set("v", "<A-j>", ":MoveBlock(1)<CR>", { silent = true, desc = "Move Block Up" })
keymap.set("v", "<A-k>", ":MoveBlock(-1)<CR>", { silent = true, desc = "Move Block Down" })
