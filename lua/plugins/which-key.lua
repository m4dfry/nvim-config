vim.o.timeout = true
vim.o.timeoutlen = 300

local wk = require("which-key")
wk.setup({})
wk.add({
    mode = { "n", "v" },
    { "<leader>c", group = "Code/LSP/Comment" },
    { "<leader>d", group = "DAP" },
    { "<leader>f", group = "Telescope" },
    { "<leader>w", group = "Windows" },
    { "<leader>x", group = "Trouble" },
    { "<leader>r", group = "Repl" },
    { "<leader>q", group = "Quit" },
})
