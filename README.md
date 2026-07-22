# Neovim Config

A personal Neovim configuration built around `lazy.nvim`, `mason.nvim`, `blink.cmp`, and a compact set of UI and workflow plugins.

The goal is simple: fast startup, sensible defaults, and keyboard-first editing with minimal friction.

## Features

- `lazy.nvim` bootstrap and plugin management
- Space as the `<leader>` key
- Auto-save on `InsertLeave`
- Built-in LSP setup with Mason integration
- Rust-focused LSP tuning for `rust-analyzer`
- `blink.cmp` completion with snippets and LSP support
- `conform.nvim` format-on-save
- `telescope.nvim` fuzzy finding
- `oil.nvim` file explorer
- `gitsigns.nvim` git hunks and blame helpers
- `flash.nvim` jump navigation
- `bufferline.nvim`, `lualine.nvim`, `dropbar.nvim`, `incline.nvim` for a tighter UI
- `noice.nvim` and `nvim-notify` for command-line and notification UI
- `which-key.nvim` for leader-key discoverability
- `catppuccin` Mocha theme with transparency
- Tree-sitter parsing and highlight support

## Requirements

- A recent Neovim build with built-in LSP config APIs
- `git`
- Recommended external tools:
  - `ripgrep` for Telescope grep
  - `stylua`, `rustfmt`
  - `prettier` or `prettierd` for web formats

Mason installs the configured language servers automatically. Formatting tools are still expected to exist on your system.

## Installation

1. Put this directory at your Neovim config path.
   - Windows: `%LOCALAPPDATA%\nvim`
   - Linux/macOS: `~/.config/nvim`
2. Start Neovim once so `lazy.nvim` can bootstrap itself.
3. Run `:Lazy sync` if you want to update or reinstall plugins.

## Keymaps

`<leader>` is `Space`.

### Core

- `<leader>w` save file
- `<leader>q` quit
- `<leader>x` save and quit
- `<Esc>` clear search highlight
- `u` undo with notification
- `<C-r>` redo with notification

### Window and buffer

- `<C-h>`, `<C-j>`, `<C-k>`, `<C-l>` move between windows
- `<leader>sv` vertical split
- `<leader>sh` horizontal split
- `<C-Left>` previous buffer
- `<C-Right>` next buffer
- `<C-Down>` delete current buffer

### Telescope

- `<leader>ff` find files
- `<leader>fg` live grep
- `<leader>fb` list open buffers
- `<leader>fr` recent files

### LSP

These mappings are available when an LSP attaches:

- `gd` go to definition
- `gD` go to declaration
- `gi` go to implementation
- `gr` find references
- `gy` go to type definition
- `K` hover docs
- `<C-k>` signature help in insert mode
- `<leader>rn` rename
- `<leader>ca` code actions
- `<leader>lf` format
- `<leader>lh` toggle inlay hints

### Git

- `]c` next hunk
- `[c` previous hunk
- `<leader>hs` stage hunk
- `<leader>hr` reset hunk
- `<leader>hp` preview hunk
- `<leader>hb` blame current line
- `<leader>hd` diff against Git

### Rust crates

Available in `Cargo.toml` buffers:

- `<leader>cc` update current crate
- `<leader>cu` upgrade all crates
- `<leader>cv` show crate versions
- `<leader>cd` show dependencies

### File explorer and navigation

- `-` open the parent directory with Oil
- `s` Flash jump
- `S` Flash Treesitter
- `r` Flash remote target in operator-pending mode

## Project Layout

```text
init.lua
lua/
  config/
    options.lua
    lazy.lua
    lsp.lua
    autocmds.lua
    keymaps.lua
  plugins/
    *.lua
lazy-lock.json
```

## Notes

- Files are auto-saved when leaving insert mode, as long as the buffer is a normal writable file.
- `conform.nvim` formats on save and falls back to LSP formatting when needed.
- Tree-sitter is installed for the languages listed in `lua/plugins/nvim-treesitter.lua`.
- `Cargo.toml` editing enables `crates.nvim` helpers automatically.

## 中文說明

If you prefer Chinese, see [README.zh-TW.md](README.zh-TW.md).
