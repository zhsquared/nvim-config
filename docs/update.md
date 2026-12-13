# Update

| To | Key | Command |
|---|---|---|
| Add or remove a language or feature (an "extra") | | `:LazyExtras`, then x on the extra; restart NeoVim |
| Update the plugins | Space l, then U | `:Lazy update` |
| Update the language servers and tools | Space c m, then U | `:Mason` |

- An extra is saved in `lazyvim.json` and a plugin update in `lazy-lock.json`; each change goes in a pull request.
- **herdr-nvim:** run its installer again ([install.md](install.md), step 2). NeoVims already running keep their version until their tab's pair is reopened.
