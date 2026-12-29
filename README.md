# Mauveppuccin Neovim Config

A personal Neovim configuration with a dark, Catppuccin-inspired look and mauve accents. It brings together a familiar editing setup, file navigation, fuzzy finding, LSP support, completion, Git signs, and a handful of quality-of-life plugins.

> **A note on the theme:** the configuration currently loads `catppuccin-mocha` and uses mauve (`#cba6f7`) and pink (`#f38ba8`) accents in parts of the UI. The result is Catppuccin-inspired with a mauve-forward palette; it does not currently select Catppuccin's dedicated `mauve` flavour.

## Screenshots

### Stylistic dashboard with custom ascii art
![Stylistic dashboard with custom ascii art](screenshots/dashboard.png)
### An IDE-like code editing environment
![An IDE-like code editing environment](screenshots/ide.png)
### Thematically customized telescope
![Thematically customized telescope](screenshots/telescope.png)
### Code completion and info display
![Code completion and info display](screenshots/completion.png)
### Image rendering inside neovim
![Image rendering inside neovim](screenshots/image-rendering.png)
### LSP Diagnostics: errors, warnings and suggestions
![LSP Diagnostics: errors, warnings and suggestions](screenshots/diagnostics.png)

## Features

- **Catppuccin-inspired appearance** — `catppuccin-mocha` colorscheme with mauve and pink accents.
- **Startup dashboard** — Alpha dashboard with several selectable ASCII banners.
- **File explorer** — NvimTree, with mauve-toned folder and file highlights.
- **Fuzzy finding** — Telescope with the native FZF sorter extension.
- **Statusline and buffers** — Lualine statusline and Barbar buffer tabs.
- **Syntax highlighting and indentation** — Treesitter parsers for a selection of common languages.
- **LSP and diagnostics** — Mason, mason-lspconfig, and nvim-lspconfig configuration.
- **Completion and snippets** — nvim-cmp, LuaSnip, and friendly-snippets.
- **Git indicators** — Gitsigns signs in the sign column.
- **Editing helpers** — autopairs, surround, and comment configuration.
- **Cursor animation** — smear-cursor.
- **Image display** — image.nvim configured with the `ueberzug` backend and `magick_cli` processor.
- **AI-assisted coding** — CodeCompanion configured to use a local OpenAI-compatible endpoint at `http://127.0.0.1:9931`, plus a DuckDuckGo MCP server command.

## Plugin overview

The configuration uses [packer.nvim](https://github.com/wbthomason/packer.nvim) to manage plugins.

| Purpose | Plugins |
| --- | --- |
| Colorscheme | Catppuccin, TokyoNight |
| Startup screen | alpha-nvim |
| File explorer | nvim-tree.lua, nvim-web-devicons |
| Tabs and statusline | barbar.nvim, lualine.nvim |
| Search | telescope.nvim, telescope-fzf-native.nvim |
| Syntax | nvim-treesitter |
| LSP and tooling | nvim-lspconfig, mason.nvim, mason-lspconfig.nvim |
| Completion | nvim-cmp, cmp-nvim-lsp, LuaSnip, cmp_luasnip, friendly-snippets |
| Git | gitsigns.nvim |
| Editing | nvim-autopairs, nvim-surround, Comment.nvim |
| Other | smear-cursor.nvim, image.nvim, transparent.nvim, codecompanion.nvim, flutter-tools.nvim |

## Requirements

Install these before setting up the configuration:

- Neovim (a recent version is recommended; the LSP setup uses the newer `vim.lsp.config` and `vim.lsp.enable` APIs).
- Git.
- A C compiler and `make` for building `telescope-fzf-native.nvim`.
- Language tooling for the languages you work with. Mason is configured to install the following servers: `lua_ls`, `csharp_ls`, `bashls`, `rust_analyzer`, `html`, `pylsp`, `cssls`, `ts_ls`, `clangd` and `emmet_ls`.
- The web development LSPs require `npm` to work.
- For image.nvim: ImageMagick (`magick`) and a working `ueberzug` setup.
- For Flutter development: the Flutter SDK and its associated tooling.

### Optional AI integration

CodeCompanion is configured for a local OpenAI-compatible service:

- Endpoint: `http://127.0.0.1:9931`
- Model name: `local`

The DuckDuckGo MCP integration expects these paths to exist:

- `~/.venvs/ddg/bin/python`
- `~/.local/bin/ddg_mcp.py`

These are machine-specific paths. Set up the corresponding local service and MCP script, or adjust `lua/core/plugin_config/ai.lua` to match your environment. The AI integration is not required for the rest of the configuration to work.

## Installation

1. **Back up your existing Neovim configuration.** If you already have one, move it somewhere safe before proceeding.
2. Clone this repository into Neovim's configuration directory:

   ```sh
   git clone https://github.com/akoscsenki-dev/mauveppuccin-nvim-config.git ~/.config/nvim
   ```

3. Start Neovim:

   ```sh
   nvim
   ```

   On first launch, the configuration bootstraps packer.nvim and starts plugin synchronization.

4. When plugin installation has finished, restart Neovim.
5. Install or configure the language servers and external tools you need.

If packer does not finish installing plugins automatically, run:

```vim
:PackerSync
```

## Keymaps

The leader key is **Space**.

### General

| Mode | Key | Action |
| --- | --- | --- |
| Normal | `Ctrl-f` | Toggle NvimTree's find-file view |
| Normal | `Space Space` | Find files with Telescope |
| Normal | `Space g` | Search text with Telescope live grep |
| Normal | `Space n` | Prompt to create a file in the current directory |
| Normal | `tt` or `Ctrl-t` | Open a terminal in a horizontal split |
| Normal | `Tab` | Enter window-command mode (`Ctrl-w`) |
| Normal | `q` | Quit the current window |
| Normal | `Q` | The new key for macro initialization |
| Normal | `l` | Open CodeCompanion chat |
| Normal | `Alt-,` | Previous buffer |
| Normal | `Alt-.` | Next buffer |
| Normal | `Alt-Left` / `Alt-Right` | Resize the current window horizontally |
| Normal | `Alt-Up` / `Alt-Down` | Resize the current window vertically |
| Normal | `Alt-,` | Switch between tabs (left) |
| Normal | `Alt-.` | Switch between tabs (right) |
| Terminal | `Esc` | Leave terminal-job mode |

The configuration also maps `é` to `$` in normal, visual, and operator-pending modes, and changes the behavior of `o`, `O`, and Enter as defined in `lua/core/keymaps.lua`.

### LSP (when a server is attached)

| Key | Action |
| --- | --- |
| `ct` | Code action |
| `rn` | Rename symbol |
| `def` | Go to definition |
| `mpl` | Go to implementation |
| `ref` | Find references with Telescope |
| `f` | Show hover information |
| `rr` | Show diagnostic details |

### Notes

- `q` is customized by Barbar: it closes the current buffer and, when all tabs are closed, opens Telescope's file picker.
- Files are automatically written on `TextChanged` and `TextChangedI` events.
- `Tab` is also used by nvim-cmp to confirm a completion item while in insert mode.

## Configuration layout

```text
.
├── init.lua
├── lua/
│   └── core/
│       ├── options.lua
│       ├── keymaps.lua
│       ├── plugins.lua
│       └── plugin_config/
│           ├── init.lua
│           ├── ai.lua
│           ├── cmp.lua
│           ├── lsp_config.lua
│           ├── lualine.lua
│           ├── nvim-tree.lua
│           ├── telescope.lua
│           ├── treesitter.lua
│           └── ...
└── plugin/
    └── packer_compiled.lua
```

- `init.lua` loads the core options, plugin declarations, plugin configuration, and keymaps.
- `lua/core/options.lua` contains Neovim editor options.
- `lua/core/keymaps.lua` contains general keymaps and the automatic-write autocmd.
- `lua/core/plugins.lua` bootstraps packer.nvim and declares plugins.
- `lua/core/plugin_config/` contains individual plugin configurations.

## Customization

- **Colorscheme:** edit `lua/core/plugin_config/tokyonight.lua`. Despite the filename, this file currently sets `catppuccin-mocha`.
- **Statusline colors and sections:** edit `lua/core/plugin_config/lualine.lua`.
- **Editor options:** edit `lua/core/options.lua`.
- **Keybindings:** edit `lua/core/keymaps.lua`.
- **Plugin list:** edit `lua/core/plugins.lua`.
- **Plugin behavior:** edit the matching file in `lua/core/plugin_config/`.

After changing plugin declarations, run `:PackerSync`.

## License

This configuration is licensed under the [MIT License](LICENSE).

Copyright (c) 2026 akoscsenki-dev
