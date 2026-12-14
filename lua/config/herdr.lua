-- Herdr's panes, from a NeoVim running in a Herdr terminal (herdr-core sets HC_TERMINAL_ID there).
local M = {}

M.inside = vim.env.HC_TERMINAL_ID ~= nil

-- Opens a PDF in Herdr's PDF viewer, beside this pane.
function M.open_pdf(file)
  local split = { direction = "right", mod = "pdf", props = { file = vim.fn.fnamemodify(file, ":p") } }
  vim.system({ "herdr-app", "do", "pane.split", vim.json.encode(split) }, { text = true }, function(r)
    if r.code ~= 0 then
      vim.schedule(function()
        vim.notify("PDF viewer: " .. vim.trim(r.stderr ~= "" and r.stderr or r.stdout), vim.log.levels.ERROR)
      end)
    end
  end)
end

return M
