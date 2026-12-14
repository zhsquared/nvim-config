# Use

Space is the leader key: pressed alone, it lists what follows (Space s k searches every key).

Scrolling isn't animated, since the Herdr app's terminal lags on animation; Space u S turns it on until NeoVim restarts.

## Files in Herdr

| To | Do | Command |
|---|---|---|
| Open a file | Click it in the Files panel: a text file opens in the tab's NeoVim, in a pane beside the focused one. The next file opens in the same NeoVim, as another tab along its top. | `nvim <file>` |
| See Markdown rendered | Right-click it in the Files panel, then **Preview** | `herdr-app do pane.split '{"direction":"right","mod":"herdr-md","props":{"file":"/path/to/file.md"}}'` |
| Read a PDF | Click it in the Files panel, or open it in NeoVim: it opens in Herdr's PDF viewer | `herdr-app do pane.split '{"direction":"right","mod":"pdf","props":{"file":"/path/to/file.pdf"}}'` |
| Go to the next or previous file tab | Shift+L, Shift+H, or click the tab | `:bnext`, `:bprevious` |
| Close a file's tab | Space b d | `:bdelete` |
| Save | Ctrl+S | `:w` |

Each Herdr tab has its own NeoVim. Closing its pane or the tab ends it, so save first.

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
| Pick Python's virtual environment | Space c v | `:VenvSelect` |

- **C++** needs a `compile_commands.json` at the project root to know the build flags. CMake writes one with `cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`.
- **Python:** basedpyright checks types (its "standard" mode), Ruff lints and formats.

## Tasks

The `TODO.md` lists in a sidebar left of the editor, from todo-app, where its install linked them (Install, step 6).

| To | Key | Command |
|---|---|---|
| Open the Tasks view for NeoVim's folder, or close it | Space T (Shift+T) | `:lua require("todo").toggle()` |
| Open it for a folder | | `:TodoTasks <folder>` |
| Open a folder, or a task's `TODO.md` at its line | Enter or a double-click | |
| Check a task off, or reopen it | `x`, or a click on its mark | |
| The sorted list, every list, completed tasks | `v`, `a`, `h` | |
| Filter, preview the file, read the lists again, close | `/`, `P`, `R`, `q` | |

