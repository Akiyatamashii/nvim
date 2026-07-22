# Neovim 設定

這是一份以 `lazy.nvim`、`mason.nvim`、`blink.cmp` 為核心的 Neovim 設定，主要支援 Rust、Lua、Python、C/C++ 與前端開發。

目標是啟動快速、鍵盤操作優先，並整合搜尋、檔案瀏覽、LSP、格式化與 Git 工作流。

## 功能

- `lazy.nvim` 自動安裝與管理插件，並由 `lazy-lock.json` 鎖定版本
- `Space` 作為 `<leader>`，搭配 `which-key.nvim` 顯示快捷鍵說明
- 相對行號、持久化 undo、系統剪貼簿，以及關閉 swap file
- 離開 Insert mode 時自動儲存一般可寫入檔案
- 透過 `nvim-lspconfig` 與 Mason 提供 LSP
- 預設 LSP：`lua_ls`、`pyright`、`rust_analyzer`、`ts_ls`、`svelte`、`html`、`cssls`、`jsonls`、`clangd`
- Rust Analyzer 支援全部 Cargo features、Clippy、proc macro 與 inlay hints
- `blink.cmp` 補全，支援 LSP、路徑、buffer、snippet 與 `lazydev`
- `conform.nvim` 存檔格式化；`nvim-lint` 在讀檔、存檔及離開 Insert mode 時檢查
- `telescope.nvim`、`oil.nvim`、`flash.nvim` 提供搜尋、檔案瀏覽與快速跳轉
- `gitsigns.nvim` 提供 hunk 導覽、stage、預覽、blame 與 diff
- `dashboard-nvim` 啟動畫面，以及可選的 `cord.nvim` Discord presence
- Catppuccin Mocha、Treesitter、indent scope、pairs 與 surround
- 編輯 `Cargo.toml` 時自動啟用 `crates.nvim`

## 需求

- Neovim 0.11 或更新版本（使用 `vim.lsp.config()` / `vim.lsp.enable()`）
- `git`
- 建議使用 Nerd Font，以正常顯示插件圖示
- `ripgrep`，供 Telescope 全文搜尋使用

格式化與 lint 工具如下，需自行安裝：

| 語言 | Formatter | Linter |
| --- | --- | --- |
| Lua | `stylua` | `selene` |
| Rust | `rustfmt` | Rust Analyzer / Clippy |
| C/C++ | `clang-format` | — |
| Python | `ruff_format` | `ruff` |
| JavaScript / TypeScript / Svelte | `prettier` | `eslint_d` |
| Shell | `shfmt` | `shellcheck` |
| Markdown | `prettier` | `markdownlint` |

Mason 會自動安裝設定中的 LSP server，但 formatter 與 linter 需要另外安裝。

## 安裝

1. 將此資料夾放到 Neovim 設定路徑：
   - Windows：`%LOCALAPPDATA%\\nvim`
   - Linux/macOS：`~/.config/nvim`
2. 第一次啟動 Neovim 時，`lazy.nvim` 會自動安裝插件。
3. 使用 `:Mason` 檢查 LSP，使用 `:Lazy` 管理插件。
4. 需要更新或重新安裝插件時執行 `:Lazy sync`。

## 快捷鍵

`<leader>` 是 `Space`。大部分插件快捷鍵也可透過 `which-key.nvim` 查詢。

### 基本操作與視窗

- `<leader>w` 儲存；`<leader>q` 離開；`<leader>x` 儲存並離開
- `<Esc>` 清除搜尋高亮；`u` / `<C-r>` 復原 / 重做並顯示通知
- `<C-h>`、`<C-j>`、`<C-k>`、`<C-l>` 切換視窗
- `<leader>sv` / `<leader>sh` 垂直 / 水平分割
- `<C-Left>` / `<C-Right>` 上一個 / 下一個 buffer；`<C-Down>` 關閉 buffer
- Visual mode 的 `J` / `K` 上下移動選取內容

### 搜尋與跳轉

- `<leader>ff` 搜尋檔案；`<leader>fg` 全文搜尋；`<leader>fb` 開啟的 buffer；`<leader>fr` 最近檔案
- `-` 用 Oil 開啟上一層目錄
- `s` Flash jump；`S` Flash Treesitter；operator-pending mode 的 `r` Flash remote target

### LSP 與診斷

以下快捷鍵在 LSP attach 後可用：

- `gd`、`gD`、`gi`、`gr`、`gy`：定義、宣告、實作、引用、型別定義
- `K` 顯示文件；Insert mode 的 `<C-k>` 顯示函式簽名
- `<leader>rn` 重新命名；`<leader>ca` 程式碼動作；`<leader>lf` LSP 格式化；`<leader>lh` 切換 inlay hints
- `<leader>dd` 診斷浮窗；`<leader>dl` 診斷列表；`<leader>dn` / `<leader>dp` 下一個 / 上一個診斷
- `<leader>F` 使用 Conform 格式化；`<leader>ll` 執行 lint

### Git 與 Rust crates

- `]c` / `[c` 下一個 / 上一個 Git hunk
- `<leader>hs` stage；`<leader>hr` 還原；`<leader>hp` 預覽；`<leader>hb` blame；`<leader>hd` diff
- 在 `Cargo.toml`：`<leader>cc` 更新 crate；`<leader>cu` 更新全部；`<leader>cv` 查看版本；`<leader>cd` 查看依賴

## 專案結構

```text
init.lua
lua/
  config/       編輯器選項、啟動、LSP、自動命令與快捷鍵
  plugins/      lazy.nvim 插件設定
lazy-lock.json  鎖定的插件版本
```

## 備註

- 存檔格式化使用 Conform；沒有外部 formatter 時會退回 LSP 格式化。
- Rust Analyzer 由設定明確啟用；其他 Mason LSP 安裝後會自動啟用。
- Treesitter 會安裝 `lua/plugins/nvim-treesitter.lua` 列出的 parser。
- 設定 `NVIM_SERVER=1` 時會停用 `cord.nvim`。

## English README

英文說明請參考 [README.md](README.md)。
