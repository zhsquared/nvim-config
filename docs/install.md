# Install

On Linux (x86-64), with the Herdr app open.

1. **This config as NeoVim's,** through a link, so the clone can live anywhere:

   ```sh
   git clone https://github.com/zhsquared/nvim-config.git nvim-config.repo
   ln -s "$PWD/nvim-config.repo" ~/.config/nvim
   ```

2. **Search and the clipboard,** from apt: ripgrep (Space s g, text in files), fd (Space f f, files; Space c v, Python's virtual environments) and, on Wayland, wl-clipboard (copy and paste with other apps). Ubuntu names fd `fdfind`, so a link gives it its usual name:

   ```sh
   sudo apt install ripgrep fd-find wl-clipboard && ln -s /usr/bin/fdfind ~/.local/bin/fd
   ```

3. **herdr-nvim and NeoVim,** with herdr-nvim's installer, which checks both downloads against their published SHA-256:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/ChmaraX/herdr-nvim/main/install.sh | sh -s -- --app --install-nvim --version v1.3.1 -- --panel-width 368
   ```

   - `--version v1.3.1`: the newest release whose Linux build runs on Ubuntu 24.04 (glibc 2.39); 1.4.0's needs glibc 2.43.
   - `--panel-width 368`: the side panel keeps its width; it also holds Changes and Tasks.
   - NeoVim goes in `~/.local/share/herdr-nvim/nvim/`; `~/.config/herdr-nvim/config.toml` (`nvim_bin`) points herdr-nvim at it. It isn't on the PATH.
   - The installer puts herdr-nvim's tree in the layout's Files slot, adds its keys where they're free (`cmd-e`, `cmd-o`, `cmd-shift-e`), and lists what it changed.

4. **Plugins, language servers and parsers:** open NeoVim with Files in the tab bar (`herdr-app do mod.open '{"name":"herdr-nvim"}'`), then a Python or C++ file. LazyVim installs its plugins, Mason the language servers and tools, and nvim-treesitter builds its parsers with gcc. Space c m (`:Mason`) shows Mason's progress. When it's done, `:checkhealth` lists anything missing.

Needed on the machine: git, curl, tar, unzip, gcc, Python 3 with venv (Mason's Python packages) and Node with npm (Mason's npm packages).

To take herdr-nvim out (its mods, keys and layout changes; the Files slot goes back to what it held):

```sh
curl -fsSL https://raw.githubusercontent.com/ChmaraX/herdr-nvim/main/install.sh | sh -s -- --app --uninstall --version v1.3.1
```
