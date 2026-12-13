# Update

| To | Key | Command |
|---|---|---|
| Add or remove a language or feature (an "extra") | | `:LazyExtras`, then x on the extra; restart NeoVim |
| Update the plugins | Space l, then U | `:Lazy update` |
| Update the language servers and tools | Space c m, then U | `:Mason` |

- An extra is saved in `lazyvim.json` and a plugin update in `lazy-lock.json`; each change goes in a pull request.
- **NeoVim itself:** a newer release goes in its own `~/.local/opt/nvim-<version>/`, and the `~/.local/bin/nvim` link moves to it ([install.md](install.md), step 3).
