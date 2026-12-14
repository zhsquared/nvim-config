# Install

On Linux (x86-64).

1. **This config as NeoVim's,** through a link, so the clone can live anywhere:

   ```sh
   git clone https://github.com/zhsquared/nvim-config.git nvim-config.repo
   ln -s "$PWD/nvim-config.repo" ~/.config/nvim
   ```

2. **Search and the clipboard,** from apt: ripgrep (Space s g, text in files), fd (Space f f, files; Space c v, Python's virtual environments) and, on Wayland, wl-clipboard (copy and paste with other apps). Ubuntu names fd `fdfind`, so a link gives it its usual name:

   ```sh
   sudo apt install ripgrep fd-find wl-clipboard && ln -s /usr/bin/fdfind ~/.local/bin/fd
   ```

3. **NeoVim** 0.11.2 or newer (LazyVim's minimum), from NeoVim's release, checked against the SHA-256 GitHub lists for it:

   ```sh
   v=0.13.0 f=nvim-linux-x86_64.tar.gz; cd ~/.local/opt
   curl -fsSLO "https://github.com/neovim/neovim/releases/download/v$v/$f"
   echo "$(gh api repos/neovim/neovim/releases/tags/v$v --jq ".assets[] | select(.name==\"$f\") | .digest" | cut -d: -f2)  $f" | sha256sum -c \
     && tar -xzf $f && mv nvim-linux-x86_64 nvim-$v && rm $f && ln -s ~/.local/opt/nvim-$v/bin/nvim ~/.local/bin/nvim
   ```

4. **Herdr's Files panel,** so a click opens a file in NeoVim: [herdr-pdf](https://github.com/zhsquared/herdr-pdf)'s install (`npm run install-herdr` in its clone, with the Herdr app open).

5. **Plugins, language servers and parsers:** open a Python or C++ file, from the Files panel or with `nvim <file>`. LazyVim installs its plugins, Mason the language servers and tools (with the debuggers' debugpy and codelldb, and CMake's neocmakelsp, cmakelang and cmakelint), and nvim-treesitter builds its parsers with gcc. Space c m (`:Mason`) shows Mason's progress. When it's done, `:checkhealth` lists anything missing.
6. **The Tasks view** of the `TODO.md` lists, optional: todo-app's install (`npm run install-nvim -- --root <vault>` in its clone) links it to `~/.local/share/todo-app/nvim`, where `lua/plugins/todo.lua` loads it. Without that link, the spec is skipped.

Needed on the machine: git, curl, tar, unzip, gcc, Python 3 with venv (Mason's Python packages) and Node with npm (Mason's npm packages).
