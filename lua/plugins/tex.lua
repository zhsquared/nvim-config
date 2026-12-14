local herdr = require("config.herdr")

return {
  {
    "lervag/vimtex",
    init = function()
      if not herdr.inside then
        return
      end
      -- Herdr's PDF pane redraws on every rebuild and keeps its page, so vimtex opens no viewer of its
      -- own; \lv opens the pane once.
      vim.g.vimtex_view_enabled = 0
      vim.api.nvim_create_autocmd("User", {
        group = vim.api.nvim_create_augroup("herdr_vimtex", { clear = true }),
        pattern = "VimtexEventInitPost",
        callback = function(ev)
          vim.keymap.set("n", "<localleader>lv", function()
            local pdf = vim.fn.eval("b:vimtex.compiler.get_file('pdf')")
            if pdf == "" then
              vim.notify("No PDF yet: \\ll compiles it", vim.log.levels.WARN)
            else
              herdr.open_pdf(pdf)
            end
          end, { buffer = ev.buf, desc = "View the PDF in Herdr" })
        end,
      })
    end,
  },
}
