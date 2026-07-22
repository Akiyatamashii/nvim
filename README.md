# Neovim Config

A personal Neovim configuration built around `lazy.nvim`, `mason.nvim`, `blink.cmp`, and a compact set of UI and workflow plugins.

The configuration is aimed at fast startup, keyboard-first editing, and a practical Rust, Lua, Python, C/C++, and web development workflow.

## Features

- `lazy.nvim` bootstraps and manages plugins; `lazy-lock.json` pins versions
- Space as the `<leader>` key, with `which-key.nvim` descriptions
- Relative line numbers, persistent undo, system clipboard integration, and no swap files
- Automatic save when leaving Insert mode for normal writable files
- LSP support through `nvim-lspconfig` and Mason
- Configured LSP servers: `lua_ls`, `pyright`, `rust_analyzer`, `ts_ls`, `svelte`, `html`, `cssls`, `jsonls`, and `clangd`
- Rust Analyzer configured with all Cargo features, Clippy checks, proc macros, and inlay hints
- `blink.cmp` completion with LSP, path, buffer, snippets, and `lazydev` sources
- `conform.nvim` format-on-save and `nvim-lint` diagnostics on write, read, and `InsertLeave`
- `telescope.nvim`, `oil.nvim`, and `flash.nvim` for finding, browsing, and jumping
- `gitsigns.nvim` hunk navigation, staging, preview, blame, and diff helpers
- `bufferline.nvim`, `lualine.nvim`, `dropbar.nvim`, `incline.nvim`, `noice.nvim`, and `nvim-notify` UI enhancements
- `dashboard-nvim` start screen and optional `cord.nvim` Discord presence
- Catppuccin Mocha theme, Treesitter highlighting, indent scope, pairs, and surround helpers
- `crates.nvim` helpers when editing `Cargo.toml`

## Requirements

- Neovim 0.11 or newer (the configuration uses the current `vim.lsp.config()` / `vim.lsp.enable()` APIs)
- `git`
- A Nerd Font is recommended for plugin icons
- `ripgrep` for Telescope live grep

The following external tools are used when available by the configured formatters and linters:

| Language | Formatters | Linters |
| --- | --- | --- |
| Lua | `stylua` | `selene` |
| Rust | `rustfmt` | Rust Analyzer / Clippy |
| C/C++ | `clang-format` | — |
| Python | `ruff_format` | `ruff` |
| JavaScript / TypeScript / Svelte | `prettier` | `eslint_d` |
| Shell | `shfmt` | `shellcheck` |
| Markdown | `prettier` | `markdownlint` |

Mason installs the configured LSP servers automatically. Formatters and linters must be installed separately.

## Installation

1. Clone or copy this directory to your Neovim config path:
   - Windows: `%LOCALAPPDATA%\\nvim`
   - Linux/macOS: `~/.config/nvim`
2. Start Neovim. `lazy.nvim` bootstraps and installs the plugins automatically.
3. Use `:Mason` to check LSP servers and `:Lazy` to manage plugins.
4. Run `:Lazy sync` when you want to update or reinstall plugins.

## Keymaps

`<leader>` is `Space`. Most plugin mappings are also discoverable through `which-key.nvim`.

### Core and windows

- `<leader>w` save; `<leader>q` quit; `<leader>x` save and quit
- `<Esc>` clear search highlight
- `u` / `<C-r>` undo / redo with notifications
- `<C-h>`, `<C-j>`, `<C-k>`, `<C-l>` move between windows
- `<leader>sv` / `<leader>sh` vertical / horizontal split
- `<C-Left>` / `<C-Right>` previous / next buffer; `<C-Down>` delete buffer
- Visual-mode `J` / `K` move the selected lines down / up

### Search and navigation

- `<leader>ff` find files; `<leader>fg` live grep; `<leader>fb` open buffers; `<leader>fr` recent files
- `-` open the parent directory with Oil
- `s` Flash jump; `S` Flash Treesitter; `r` Flash remote target in operator-pending mode

### LSP and diagnostics

These mappings are available after an LSP attaches:

- `gd`, `gD`, `gi`, `gr`, `gy` definition, declaration, implementation, references, and type definition
- `K` hover documentation; Insert-mode `<C-k>` signature help
- `<leader>rn` rename; `<leader>ca` code action; `<leader>lf` LSP format; `<leader>lh` toggle inlay hints
- `<leader>dd` diagnostic float; `<leader>dl` diagnostic list; `<leader>dn` / `<leader>dp` next / previous diagnostic
- `<leader>F` format with Conform; `<leader>ll` run the configured linter

### Git and Rust crates

- `]c` / `[c` next / previous Git hunk
- `<leader>hs` stage; `<leader>hr` reset; `<leader>hp` preview; `<leader>hb` blame; `<leader>hd` diff
- In `Cargo.toml`: `<leader>cc` update crate; `<leader>cu` upgrade all; `<leader>cv` show versions; `<leader>cd` show dependencies

## Project layout

```text
init.lua
lua/
  config/       editor options, startup, LSP, autocmds, and keymaps
  plugins/      lazy.nvim plugin specifications
lazy-lock.json  pinned plugin revisions
```

## Notes

- Format-on-save uses Conform and falls back to LSP formatting when no external formatter is available.
- Rust Analyzer is enabled explicitly; the other Mason-managed servers are enabled automatically after installation.
- Treesitter parsers are installed on startup for the languages listed in `lua/plugins/nvim-treesitter.lua`.
- `cord.nvim` is disabled when `NVIM_SERVER=1`.

## 中文說明

中文說明請參考 [README.zh-TW.md](README.zh-TW.md)。
