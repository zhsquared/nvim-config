-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- The Python extra reads this before it loads: basedpyright adds inlay hints and semantic highlighting.
vim.g.lazyvim_python_lsp = "basedpyright"

-- LazyVim wraps only prose files; here every file wraps, since Herdr's split panes are narrow.
-- Space u w turns it off for one buffer.
vim.opt.wrap = true
-- A folded line keeps the indent of the line it continues.
vim.opt.breakindent = true
