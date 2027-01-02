<p align="center">
  <img src="assets/icon.svg" alt="mauveppuccin-nvim-config icon" width="128">
</p>

<h1 align="center">mauveppuccin-nvim-config</h1>

<h3 align="center">A customized Neovim configuration with a Catppuccin Mocha and Mauve aesthetic.</h3>

<p align="center">
  <b>Created by <a href="https://akoscsenki-dev.github.io/">akoscsenki-dev</a></b>
</p>

---

## Overview

**mauveppuccin-nvim-config** is my personal Neovim configuration, built around the Catppuccin color scheme with a strong focus on its Mauve accent.

The configuration combines a clean aesthetic with productivity-focused features, custom keybindings, LSP integration, fuzzy finding, and a personalized interface.

The goal is to create a comfortable, visually consistent, and efficient development environment without sacrificing functionality.

## Screenshots

### Dashboard

![Dashboard](assets/screenshots/dashboard.png)

### Editor and tabline

![Editor and tabline](assets/screenshots/ide.png)

### Telescope

![Telescope](assets/screenshots/telescope.png)

### File explorer

![File explorer](assets/screenshots/files.png)

### LSP and completion

![LSP and completion](assets/screenshots/completion.png)

### Errors and other diagnostics
![Errors and diagnostics](assets/screenshots/diagnostics.png)

### Image rendering
![Image rendering](assets/screenshots/image-rendering.png)

## Features

- **Catppuccin Mocha:** Mauve-inspired color palette throughout the editor.
- **Terminal transparency:** Supports transparent terminals. When running inside a transparent terminal, Neovim's backgrounds are configured to remain transparent, allowing the terminal's own background and wallpaper to show through instead of displaying solid background colors.
- **Custom Alpha dashboard:** Multiple selectable ASCII art headers.
- **Custom tabline:** Personalized buffer display with file icons, diagnostic error counts, and modified-buffer indicators.
- **LSP integration:** Hover information, code actions, renaming, definitions, implementations, and references.
- **Telescope:** Fuzzy file finding and live grep.
- **CodeCompanion:** AI-assisted coding directly inside Neovim.
- **Optional: Autosave:** Automatically saves normal file buffers when text changes. Commented out by default
- **Custom buffer management:** Close buffers without unnecessarily disrupting the window layout.
- **Smear cursor:** Smooth cursor animations.
- **Mini.files:** File navigation and management.
- **Flutter development:** Integrated Flutter tooling.

## Plugins

| Plugin | Purpose |
| ------ | ------- |
| [alpha.nvim](https://github.com/goolord/alpha-nvim) | Custom startup dashboard |
| [autopairs](https://github.com/windwp/nvim-autopairs) | Automatic bracket and quote pairing |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Completion engine |
| [catppuccin](https://github.com/catppuccin/nvim) | Color scheme |
| [comment.nvim](https://github.com/numToStr/Comment.nvim) | Comment toggling |
| [codecompanion.nvim](https://github.com/olimorris/codecompanion.nvim) | AI coding assistant |
| [flutter-tools.nvim](https://github.com/nvim-flutter/flutter-tools.nvim) | Flutter development |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git integration |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File icons |
| [image.nvim](https://github.com/3rd/image.nvim) | Image rendering |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | LSP/tool installer |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [mini.files](https://github.com/nvim-mini/mini.files) | File explorer |
| [smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim) | Cursor animation |
| [nvim-surround](https://github.com/kylechui/nvim-surround) | Surround editing |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting and parsing |

## Custom Keybindings

The configuration uses a space (` `) as both the global and local leader key.

### LSP

| Key | Action |
| --- | ------ |
| `rr` | Show diagnostic error |
| `f` | Hover information |
| `ct` | Code action |
| `rn` | Rename symbol |
| `def` | Go to definition |
| `mpl` | Go to implementation |
| `ref` | Find references |
| `<Space>f` | Format the file using the attached language server |

### Telescope

| Key | Action |
| --- | ------ |
| `<Space><Space>` | Find files |
| `<Space>g` | Live grep |

### General

| Key | Action |
| --- | ------ |
| `é` | Jump to end of line (`$`) |
| `<Tab>` | Window command prefix (`<C-w>`) |
| `tt` | Open terminal in horizontal split |
| `<C-t>` | Open terminal in horizontal split |
| `Q` | Enter the `q` command for macros |
| `l` | Open CodeCompanion chat |
| `o` | Insert a new line below |
| `O` | Insert a new line above |
| `q` | Close current buffer |
| `<Esc>` | Exit terminal mode |

### Window Management

| Key | Action |
| --- | ------ |
| `<A-Left>` | Decrease window width |
| `<A-Right>` | Increase window width |
| `<A-Up>` | Increase window height |
| `<A-Down>` | Decrease window height |

### Buffer Navigation

| Key | Action |
| --- | ------ |
| `<A-,>` | Previous buffer |
| `<A-.>` | Next buffer |

### File Management

| Key | Action |
| --- | ------ |
| `<Space>n` | Create a new file in the current directory |
| `<Space>e` | Open mini.files explorer

## Custom Interface

### Transparency

Transparency is an important part of the visual design.

When Neovim is opened inside a terminal with transparency enabled, the configuration allows the terminal background to show through the editor.

Background highlights are configured to avoid overriding the terminal's background, keeping the Catppuccin Mauve colors while maintaining a consistent appearance with the surrounding desktop environment.

This makes the configuration work particularly well with transparent terminals and custom desktop backgrounds.

### Tabline

The configuration includes a custom Lua tabline instead of relying on the default Neovim buffer display.

Its features include:

- Catppuccin Mauve selected-buffer highlighting.
- File icons provided by `nvim-web-devicons`.
- Diagnostic error counts for individual buffers.
- Modified-buffer indicators.
- Automatic redraw when diagnostics change.
- Transparent tabline background.

The custom colors use the following palette:

| Color | Hex |
| ----- | --- |
| Mauve | `#cba6f7` |
| Base | `#1e1e2e` |
| Darker | `#11111b` |
| Muted | `#6c7086` |

### Alpha Dashboard

The startup dashboard is powered by `alpha.nvim`.

It includes multiple custom ASCII art headers that can be selected and customized.

### Editor Behavior

Some additional configuration choices:

- Relative and absolute line numbers.
- True color support.
- Rounded floating-window borders.
- Automatic directory switching.
- Two-space indentation.
- Smart case-sensitive searching.
- System clipboard integration.
- Mouse support.
- Cursor-line highlighting.
- Automatic saving of normal file buffers.

## Directory Structure

```text
~/.config/nvim/
│
├── assets/
│   └── icon.svg
├── lua/
│   ├── config/
│   │   ├── headers.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   ├── options.lua
│   │   └── tabline.lua
│   │
│   └── plugins/
│       ├── alpha.lua
│       ├── autopairs.lua
│       ├── blink-cmp.lua
│       ├── catppuccin.lua
│       ├── codecompanion.lua
│       ├── comment.lua
│       ├── flutter-tools.lua
│       ├── gitsigns.lua
│       ├── icons.lua
│       ├── image.lua
│       ├── lsp.lua
│       ├── lualine.lua
│       ├── mini-files.lua
│       ├── smear-cursor.lua
│       ├── surround.lua
│       ├── telescope.lua
│       └── treesitter.lua
│
├── screenshots/
├── .gitignore
├── .luarc.json
├── init.lua
├── lazy-lock.json
├── LICENSE
└── README.md
```

## Installation

Clone the repository:

```bash
git clone https://github.com/akoscsenki-dev/mauveppuccin-nvim-config.git ~/.config/nvim
```

Start Neovim:

```bash
nvim
```

The configuration uses [`lazy.nvim`](https://github.com/folke/lazy.nvim) as its plugin manager. Plugin installation is handled by the configuration.

**Note:** Back up your existing Neovim configuration before replacing it.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Made with 💜 and Neovim.
</p>
