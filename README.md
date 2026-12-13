# nvim-config

A NeoVim config built on [LazyVim](https://www.lazyvim.org/), used inside the [Herdr](https://herdr.dev) desktop app through [herdr-nvim](https://github.com/ChmaraX/herdr-nvim): one NeoVim per tab beside the agents, opened from the Files panel.

| Doc | What it covers |
|---|---|
| [docs/install.md](docs/install.md) | Installing herdr-nvim, NeoVim and this config |
| [docs/use.md](docs/use.md) | Opening files, the agent's files, comments to the agent, code features, PDFs and Markdown |
| [docs/update.md](docs/update.md) | Adding a language, updating plugins, servers and herdr-nvim |

## What's in it

- LazyVim's [starter](https://github.com/LazyVim/starter) as it comes, plus:
  - the Python and C++ extras, in `lazyvim.json` (where `:LazyExtras` keeps them);
  - basedpyright as Python's language server (`lua/config/options.lua`), in its "standard" mode (`lua/plugins/lsp.lua`);
  - PDFs opened in Herdr's PDF viewer ([herdr-pdf](https://github.com/zhsquared/herdr-pdf)), in `lua/config/autocmds.lua`.
- `lazy-lock.json`: the commit of every plugin, so each machine runs the same ones.

License: Apache-2.0, as LazyVim's starter.
