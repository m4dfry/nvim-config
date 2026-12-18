require("config.globals")
require("config.options")
require("config.keymaps")
require("config.functions")
require("config.diagnostic")

-- Built-in runtime plugins that are not used (previously lazy.nvim's performance.rtp.disabled_plugins)
vim.g.loaded_gzip = 1
vim.g.loaded_matchit = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1

-- Install/load plugins with the built-in vim.pack, then configure them
require("config.pack")
require("plugins")
