# nvim-config

A NeoVim config built on [LazyVim](https://www.lazyvim.org/), used inside the [Herdr](https://herdr.dev) desktop app: a click on a text file in Herdr's Files panel opens it in the tab's NeoVim, through [herdr-pdf](https://github.com/zhsquared/herdr-pdf)'s Files panel.

| Doc | What it covers |
|---|---|
| [docs/install.md](docs/install.md) | Installing NeoVim, this config and the Files panel |
| [docs/use.md](docs/use.md) | Opening files from Herdr (PDFs and Markdown too), code features, debugging, CMake, LaTeX, Markdown, the Tasks view |
| [docs/update.md](docs/update.md) | Adding a language, updating plugins and servers |

## What's in it

- LazyVim's [starter](https://github.com/LazyVim/starter) as it comes, plus:
  - the Python, C++, CMake, TeX and Markdown extras, and debugging (`dap.core`), in `lazyvim.json` (where `:LazyExtras` keeps them);
  - basedpyright as Python's language server (`lua/config/options.lua`), in its "standard" mode (`lua/plugins/lsp.lua`);
  - in a Herdr terminal, PDFs opened in NeoVim go to Herdr's PDF viewer ([herdr-pdf](https://github.com/zhsquared/herdr-pdf)), in `lua/config/autocmds.lua`, and so does a compiled LaTeX file's PDF on `\lv`, with vimtex's own viewer off (`lua/plugins/tex.lua`); both go through `lua/config/herdr.lua`;
  - todo-app's Tasks view of the `TODO.md` lists, where todo-app's install linked it, on Space T (`lua/plugins/todo.lua`);
  - the Markdown extra without its formatters, markdownlint or browser preview, and marksman without its completions or its "ambiguous link" warnings, which don't fit relative links (`lua/plugins/markdown.lua`);
  - no animated scrolling, which the Herdr app's terminal lags on (`lua/plugins/ui.lua`);
  - the Kimbie Dark colorscheme: Jan T. Sott's [Kimbie](https://github.com/idleberg/Kimbie.tmTheme) palette (CC BY-SA 4.0) made into highlights by [mini.base16](https://github.com/nvim-mini/mini.base16) (`colors/kimbie-dark.lua`, `lua/plugins/colorscheme.lua`).
- `lazy-lock.json`: the commit of every plugin, so each machine runs the same ones.

License: Apache-2.0, as LazyVim's starter.
