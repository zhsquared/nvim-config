-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- NeoVim can't show a PDF: in a Herdr terminal, Herdr's PDF viewer opens it beside this pane, and
-- the buffer is dropped once BufReadCmd has returned.
local herdr = require("config.herdr")
if herdr.inside then
  vim.api.nvim_create_autocmd("BufReadCmd", {
    group = vim.api.nvim_create_augroup("herdr_pdf", { clear = true }),
    pattern = "*.pdf",
    callback = function(ev)
      herdr.open_pdf(ev.match)
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(ev.buf) then
          vim.api.nvim_buf_delete(ev.buf, { force = true })
        end
      end)
    end,
  })
end
