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

- **C++** needs a `compile_commands.json` at the project root to know the build flags. CMake writes one with `cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON` (or `:CMakeGenerate`), and PlatformIO with `pio run -t compiledb`.
- **Python:** basedpyright checks types (its "standard" mode), Ruff lints and formats.

## Debugging (Python, C and C++)

| To | Key | Command |
|---|---|---|
| Set or clear a breakpoint (one with a condition) | Space d b (Space d B) | `:DapToggleBreakpoint` |
| Start, or go on to the next breakpoint | Space d c | `:DapContinue` |
| Step over, into, out | Space d O, Space d i, Space d o | `:DapStepOver`, `:DapStepInto`, `:DapStepOut` |
| Run to the cursor, run the last session again | Space d C, Space d l | |
| Pause, stop | Space d P, Space d t | `:DapTerminate` |
| Show or hide the debugger's panels | Space d u | |
| See a value under the cursor | Space d e | |
| Debug the Python test method or class under the cursor | Space d P t, Space d P c | |

- **Starting** asks which setup to use. For Python, "Launch file" runs the file you're in, with debugpy. For C and C++ it runs a program through codelldb, built with debug information (`-g`, or CMake's Debug build).
- **While stopped:** the panels show variables, the call stack and breakpoints, and values show beside the code.
- **The `:Dap` commands** exist once the debugger has loaded, which any Space d key does.

## CMake

| To | Command |
|---|---|
| Configure the project (writes `compile_commands.json`, which clangd reads) | `:CMakeGenerate` |
| Build, run, debug a target | `:CMakeBuild`, `:CMakeRun`, `:CMakeDebug` |
| Pick the build type (Debug, Release) | `:CMakeSelectBuildType` |

The commands exist in a folder with a `CMakeLists.txt`. `CMakeLists.txt` files get completion and checks (neocmakelsp, cmakelint) and are formatted with cmakelang.

## LaTeX

vimtex and texlab, from LazyVim's TeX extra; the TeX itself is the system's TeX Live and latexmk.

| To | Keys | Command |
|---|---|---|
| Compile with latexmk, and again on every save; again stops it | `\ll` | `:VimtexCompile` |
| See the PDF | `\lv` | In a Herdr terminal, Herdr's PDF pane beside NeoVim, redrawn on every rebuild: `herdr-app do pane.split '{"direction":"right","mod":"pdf","props":{"file":"/path/to/file.pdf"}}'`. Elsewhere, vimtex's viewer: `:VimtexView` |
| See the errors and warnings | `\le` | `:VimtexErrors` |
| Delete the build files | `\lc` | `:VimtexClean` |
| See the outline | `\lt` | `:VimtexTocToggle` |

texlab completes commands, labels and citations, flags errors as you type, and `gd` on a `\ref` goes to its `\label`. Jumping from a line to its place in the PDF (SyncTeX) doesn't work with Herdr's PDF pane yet.

## Markdown

LazyVim's Markdown extra, without the parts that would change notes or nag about their style:

- **render-markdown** draws headings, lists, tables and code blocks in the editor; the line under the cursor shows its plain text. `Space u m` (`:RenderMarkdown toggle`) turns it off and on.
- **marksman** follows a link that names a folder (`../TODO.md`, `Herdr%20PDF/Herdr%20PDF.md`) with `gd`, and flags links to files that don't exist. The folder holding a `.marksman.toml` is the top of one set of notes (for Consciousness, its root), and it skips the folders named in an `.hgignore` beside it.
- **A bare link** to a file beside the note, `[CONTEXT.md](CONTEXT.md)`, is one that marksman matches by name across all notes, so its "ambiguous" warning is hidden. `gf` on it (`:edit %:h/CONTEXT.md`) opens the file beside the note.
- **Link paths** complete relative to the note once you type `./` or `../` inside `](…)`. marksman's own completions are off: they insert paths from the top folder (`/004.Blueprint/…`).
- **Left out:** formatting on save (a note saves exactly as typed), markdownlint's style warnings, and the browser preview; Herdr's Preview on a right-click in Files shows the rendered note.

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

