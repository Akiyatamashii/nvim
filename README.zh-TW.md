# Neovim 設定

這是一份以 `lazy.nvim`、`mason.nvim`、`blink.cmp` 為核心的 Neovim 設定。

目標很直接：啟動快、預設實用、以鍵盤操作為主，並把常用工作流整合進去。

## 功能

- `lazy.nvim` 自動安裝與管理插件
- `Space` 作為 `<leader>`
- 離開 Insert mode 時自動存檔
- 內建 LSP 設定，並整合 Mason
- `rust-analyzer` 的 Rust 專用調整
- `blink.cmp` 補全，支援 LSP 與 snippet
- `conform.nvim` 自動格式化
- `telescope.nvim` 模糊搜尋
- `oil.nvim` 檔案總管
- `gitsigns.nvim` Git hunk 與 blame
- `flash.nvim` 快速跳轉
- `bufferline.nvim`、`lualine.nvim`、`dropbar.nvim`、`incline.nvim` 改善介面資訊密度
- `noice.nvim` 與 `nvim-notify` 提供命令列與通知 UI
- `which-key.nvim` 幫助記憶 leader 快捷鍵
- `catppuccin` Mocha 主題與透明背景
- Tree-sitter 解析與高亮

## 需求

- 較新的 Neovim 版本，需支援內建 LSP config API
- `git`
- 建議另外安裝：
  - `ripgrep` 給 Telescope grep 用
  - `stylua`、`rustfmt`
  - `prettier` 或 `prettierd` 用於前端格式化

Mason 會自動安裝設定中的 LSP server，但 formatter 仍需要系統中可用。

## 安裝

1. 把這個資料夾放到你的 Neovim 設定路徑。
   - Windows: `%LOCALAPPDATA%\nvim`
   - Linux/macOS: `~/.config/nvim`
2. 第一次打開 Neovim 時，`lazy.nvim` 會自動 bootstrap。
3. 如果要更新或重新安裝插件，可以執行 `:Lazy sync`。

## 快捷鍵

`<leader>` 是 `Space`。

### 基本操作

- `<leader>w` 儲存
- `<leader>q` 離開
- `<leader>x` 儲存並離開
- `<Esc>` 清除搜尋高亮
- `u` 復原，並顯示通知
- `<C-r>` 重做，並顯示通知

### 視窗與 Buffer

- `<C-h>`、`<C-j>`、`<C-k>`、`<C-l>` 切換視窗
- `<leader>sv` 垂直分割
- `<leader>sh` 水平分割
- `<C-Left>` 上一個 buffer
- `<C-Right>` 下一個 buffer
- `<C-Down>` 關閉目前 buffer

### Telescope

- `<leader>ff` 搜尋檔案
- `<leader>fg` 全專案文字搜尋
- `<leader>fb` 已開啟 buffer
- `<leader>fr` 最近開啟檔案

### LSP

以下快捷鍵在 LSP attach 後才可用：

- `gd` 前往定義
- `gD` 前往宣告
- `gi` 前往實作
- `gr` 搜尋引用
- `gy` 前往型別定義
- `K` 顯示說明文件
- Insert mode 下 `<C-k>` 顯示函式簽名
- `<leader>rn` 重新命名
- `<leader>ca` 程式碼動作
- `<leader>lf` 格式化
- `<leader>lh` 切換 inlay hints

### Git

- `]c` 下一個 hunk
- `[c` 上一個 hunk
- `<leader>hs` stage 目前 hunk
- `<leader>hr` 還原目前 hunk
- `<leader>hp` 預覽目前 hunk
- `<leader>hb` 查看目前行的 blame
- `<leader>hd` 與 Git 比對差異

### Rust crates

在 `Cargo.toml` 中可用：

- `<leader>cc` 更新目前 crate
- `<leader>cu` 更新全部 crates
- `<leader>cv` 查看版本
- `<leader>cd` 查看依賴

### 檔案總管與跳轉

- `-` 用 Oil 開啟上一層目錄
- `s` Flash jump
- `S` Flash Treesitter
- `r` 在 operator-pending mode 使用 Flash remote

## 專案結構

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

## 備註

- 離開 Insert mode 時會自動儲存，但只會作用在一般可寫入的檔案。
- `conform.nvim` 會在存檔時格式化，必要時退回使用 LSP 格式化。
- `lua/plugins/nvim-treesitter.lua` 中列出的語言會自動安裝 parser。
- 開啟 `Cargo.toml` 時，`crates.nvim` 相關功能會自動啟用。

## English README

如果你想看英文版，請參考 [README.md](README.md)。
