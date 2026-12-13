# Use

Space is the leader key: pressed alone, it lists what follows (Space s k searches every key).

## In Herdr

On Linux, herdr-nvim's `cmd` keys use the Super key (the Windows key).

| To | Key | Command |
|---|---|---|
| Open or close the file tree with this tab's NeoVim | Files in the tab bar, or Super+E | `herdr-app do mod.open '{"name":"herdr-nvim"}'` |
| Open a file the agent just read or edited | Super+O | `herdr-app do herdr-nvim.pick` |
| Show NeoVim's file in the tree | Super+Shift+E | `herdr-app do herdr-nvim.reveal` |
| Comment a line or selection for the agent | Space a c | `:Herdr comment` |
| List the comments | Space a l | `:Herdr list` |
| Send every comment to the agent | Space a S | `:Herdr submit` |
| See Markdown rendered, or an image | **Preview** on NeoVim's pane header | |
| Read a PDF | Click it in the tree: it opens in Herdr's PDF viewer, beside NeoVim | `herdr-app do pane.split '{"direction":"right","mod":"pdf","props":{"file":"/path/to/file.pdf"}}'` |

Closing a tab stops its NeoVim and language servers; unsaved changes are lost.

## Code (Python, C and C++)

| To | Key | Command |
|---|---|---|
| Hover docs | K | `:lua vim.lsp.buf.hover()` |
| Go to definition | g d | `:lua vim.lsp.buf.definition()` |
| References | g r | `:lua vim.lsp.buf.references()` |
| Rename | Space c r | `:lua vim.lsp.buf.rename()` |
| Code action (a fix, an import) | Space c a | `:lua vim.lsp.buf.code_action()` |
| Format (also on save) | Space c f | `:LazyFormat` |
| Next or previous problem | ] d, [ d | `:lua vim.diagnostic.jump({ count = 1 })` |
| Every problem in a list | Space x x | `:Trouble diagnostics toggle` |
| Find a file, or text in files | Space f f, Space s g | |
| Switch between a C++ source and its header | Space c h | `:LspClangdSwitchSourceHeader` |
| Pick Python's virtual environment (needs fd) | Space c v | `:VenvSelect` |

- **C++** needs a `compile_commands.json` at the project root to know the build flags. CMake writes one with `cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`.
- **Python:** basedpyright checks types, Ruff lints and formats.
