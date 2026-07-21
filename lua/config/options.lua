-----------------------------------------------
--- 編輯器設定
-----------------------------------------------
local opt = vim.opt

-- 開啟行號顯示
-- 設定行號為相對位置
opt.number = true
opt.relativenumber = true

-- tab 格數
-- 自動縮排格數
-- space替代tab字元
-- 自動縮排
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

--自動儲存
opt.autowrite = true
opt.autowriteall = true

-- 搜尋忽略大小寫
-- 智能配對大小寫搜索
opt.ignorecase = true
opt.smartcase = true

-- 滑鼠互動關閉  開啟設定為"a"
opt.mouse = ""

-- 跨windows剪貼簿
opt.clipboard = "unnamedplus"

-- 游標所在行
opt.cursorline = true

-- 不建立 swap
opt.swapfile = false

-- Undo 設定
local undo = vim.fn.stdpath("state") .. "/undo"

if vim.fn.isdirectory(undo) == 0 then
	vim.fn.mkdir(undo, "p")
end

vim.opt.undodir = undo
vim.opt.undofile = true

-- 真彩色
opt.termguicolors = true

-- Scroll 保留上下行數
opt.scrolloff = 8
opt.sidescrolloff = 8

-- 更新速度
opt.updatetime = 250

-- 左側欄寬
opt.signcolumn = "yes"

-- 分割視窗設定
opt.splitright = true
opt.splitbelow = true

-- 顯示模式關閉
opt.showmode = false

-- Timeout
opt.timeoutlen = 300

-- 指令補全設定
opt.wildmenu = true
opt.wildmode = "longest:full,full"

-- 分頁
opt.showtabline = 2
opt.expandtab = true
opt.smarttab = true
opt.shiftround = true

-- 完成選單
vim.opt.completeopt = {
	"menu",
	"menuone",
	"noselect",
}

-- 自動讀取外部修改
opt.autoread = true
