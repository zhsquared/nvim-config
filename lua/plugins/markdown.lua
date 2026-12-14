-- LazyVim's Markdown extra without the parts that would change notes or flag their style: no formatters,
-- no markdownlint, and no browser preview, which Herdr's Preview on a right-click in Files covers.
return {
  { "iamcco/markdown-preview.nvim", enabled = false },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        marksman = {
          -- Its link completions insert paths from the notes' top folder (/004.Blueprint/...), not relative
          -- ones; blink's path source completes relative to the note instead.
          on_attach = function(client)
            client.server_capabilities.completionProvider = nil
          end,
          handlers = {
            -- marksman matches a bare link (CONTEXT.md, no folder) by name across all notes, so a name that
            -- many folders share reads as ambiguous, though the link means the file beside the note.
            ["textDocument/publishDiagnostics"] = function(err, result, ctx)
              if result then
                result.diagnostics = vim.tbl_filter(function(d)
                  return not d.message:find("^Ambiguous link to document")
                end, result.diagnostics)
              end
              vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx)
            end,
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.markdown = nil
      opts.formatters_by_ft["markdown.mdx"] = nil
    end,
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = nil
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(name)
        return name ~= "markdownlint-cli2" and name ~= "markdown-toc"
      end, opts.ensure_installed or {})
    end,
  },
}
