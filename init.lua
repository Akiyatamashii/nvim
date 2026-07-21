--------------------------------------------------
--- Leader Key
--------------------------------------------------

-- 將space 設定為Leader Key
-- 之後設定快捷鍵 <leader>w = space + w
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--------------------------------------------------
--- config 導入設定
--------------------------------------------------

require("config.options")
require("config.lazy")
require("config.lsp")
require("config.autocmds")
require("config.keymaps")
