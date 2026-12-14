-- todo-app's Tasks view. Its install links the plugin here, so this config holds no path to the
-- clone, and a machine without the link skips the spec.
local dir = (vim.env.XDG_DATA_HOME or vim.fn.expand("~/.local/share")) .. "/todo-app/nvim"

return {
  {
    dir = dir,
    name = "todo",
    cond = vim.uv.fs_stat(dir) ~= nil,
    cmd = "TodoTasks",
    keys = {
      {
        "<leader>T",
        function()
          require("todo").toggle()
        end,
        desc = "Tasks (TODO.md lists)",
      },
    },
  },
}
