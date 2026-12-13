-- basedpyright's own default mode ("recommended") turns every rule on; "standard" reports type errors only.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = { typeCheckingMode = "standard" },
            },
          },
        },
      },
    },
  },
}
