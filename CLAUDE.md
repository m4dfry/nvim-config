# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A personal Neovim configuration in Lua. Plugins are managed with Neovim's built-in `vim.pack` (requires Neovim 0.12+; migrated from lazy.nvim, which itself replaced Packer). There is no build or test suite; changes are verified by launching Neovim.

## Useful commands

- Check the config loads without errors: `nvim --headless +qa`. To test without touching the real plugin dir, point `XDG_DATA_HOME`/`XDG_STATE_HOME`/`XDG_CACHE_HOME` at a temp dir (plugins then install fresh from `nvim-pack-lock.json`).
- Inside Neovim: `:packupdate` (review updates, `:write` to apply), `:packdel <name>` (remove a plugin after deleting it from the list), `:checkhealth vim.pack`, `:Mason`, `:LspInfo`.
- Format Lua with `stylua` (also run automatically on save via none-ls).

## Architecture

- `init.lua` only does `require("config")`.
- `lua/config/init.lua` loads, in order: `globals` (leader = Space), `options`, `keymaps`, `functions`, `diagnostic`; disables unused runtime plugins via `vim.g.loaded_*`; then `config.pack` and `plugins`.
- `lua/config/pack.lua` is the single `vim.pack.add({...})` list of every plugin, plus the `PackChanged` build hooks (e.g. `make` for telescope-fzf-native). Pinned versions: nvim-treesitter on the legacy `master` branch (its config uses `nvim-treesitter.configs`), blink.cmp on `1.*` tags (needed for its prebuilt binary), spring-boot.nvim at a fixed commit (required by nvim-java).
- `lua/plugins/<name>.lua` are plain scripts that configure one plugin (`require(...).setup(...)` and any plugin-specific keymaps). `lua/plugins/init.lua` requires them in an explicit, order-sensitive list — a new file must be added there, and a new plugin must also be added to `config/pack.lua`.
- There is no lazy-loading: all plugins load at startup. Dependencies are not resolved automatically, so a plugin's dependencies must be listed in `config/pack.lua` too (e.g. nvim-java needs nui.nvim, nvim-dap, spring-boot.nvim, mason.nvim).
- `nvim-pack-lock.json` pins plugin revisions and is written by vim.pack; commit it alongside plugin changes, don't edit it by hand.

### Keymaps

Keymaps are split between two places:
- `lua/config/keymaps.lua` holds global mappings, including those for plugins (LSP, Telescope `<leader>f*`, DAP `<leader>d*` and F6/F8–F10). Mappings use `opts_wdescr(desc)` so they appear in which-key.
- Some plugins define their own in their `lua/plugins/` file or via plugin options (trouble `<leader>x*`, repl `<leader>r*`, Comment `<leader>c*`, buffer-closer `<leader>qq`, tmux-navigator, move).

When adding a new `<leader>` prefix, also register the group in `lua/plugins/which-key.lua`. Check both locations for conflicts before adding a mapping (e.g. `<leader>c` is shared by LSP, Comment and Trouble).

### LSP / completion / formatting

- LSP uses the Neovim 0.11+ native API: `vim.lsp.enable("<server>")` in `lua/plugins/nvim-lspconfig.lua` (pyright, gopls, jdtls), with nvim-lspconfig supplying server defaults. There are no `require("lspconfig").x.setup{}` calls.
- Servers are installed by mason / mason-lspconfig (`ensure_installed` in `lua/plugins/mason.lua`).
- Java is handled by `nvim-java` (`lua/plugins/nvim-java.lua`), which also pulls in nvim-dap — the DAP keymaps in `keymaps.lua` rely on it.
- Completion is `blink.cmp` (replaced nvim-cmp) with the `enter` keymap preset.
- Formatting/linting is `none-ls` (stylua, goimports, golangci_lint) with format-on-save via a `BufWritePre` autocmd; `<leader>cf` formats manually.

## Conventions

- Colorscheme: nightfox (`terafox`).
- Indentation in options is 4 spaces; existing files mix tabs and spaces — follow the style of the file being edited.
- `.luarc.json` declares `vim` as a global for lua_ls.
