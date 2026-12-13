-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- NeoVim can't show a PDF: inside the Herdr app (herdr-nvim sets HERDR_NVIM_HOST), Herdr's PDF
-- viewer opens it beside this pane, and the buffer is dropped once BufReadCmd has returned.
if vim.env.HERDR_NVIM_HOST == "app" then
  vim.api.nvim_create_autocmd("BufReadCmd", {
    group = vim.api.nvim_create_augroup("herdr_pdf", { clear = true }),
    pattern = "*.pdf",
    callback = function(ev)
      local split = { direction = "right", mod = "pdf", props = { file = vim.fn.fnamemodify(ev.match, ":p") } }
      local argv = { vim.env.HERDR_APP_BIN or "herdr-app", "do", "pane.split", vim.json.encode(split) }
      vim.system(argv, { text = true }, function(r)
        if r.code ~= 0 then
          vim.schedule(function()
            vim.notify("PDF viewer: " .. vim.trim(r.stderr ~= "" and r.stderr or r.stdout), vim.log.levels.ERROR)
          end)
        end
      end)
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(ev.buf) then
          vim.api.nvim_buf_delete(ev.buf, { force = true })
        end
      end)
    end,
  })
end
