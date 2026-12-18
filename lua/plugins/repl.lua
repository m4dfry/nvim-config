vim.g["repl_filetype_commands"] = {
    javascript = "node",
    python = "ipython --no-autoindent"
}

vim.keymap.set("n", "<leader>rt", "<cmd>ReplToggle<cr>", { desc = "Toggle nvim-repl" })
vim.keymap.set("n", "<leader>rc", "<cmd>ReplRunCell<cr>", { desc = "nvim-repl run cell" })
