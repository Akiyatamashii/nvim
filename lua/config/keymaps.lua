local keymap = vim.keymap

-----------------------------------------------------------------
--- 儲存退出
------------------------------------------------------------------

keymap.set("n", "<leader>w", ":w<CR>", {
	desc = "快速儲存",
})
keymap.set("n", "<leader>q", ":q<CR>", {
	desc = "快速退出",
})
keymap.set("n", "<leader>x", ":x<CR>", {
	desc = "退出並保存",
})
keymap.set("n", "<Esc>", "<cmd>noh<CR><Esc>", {
	desc = "移除搜索高亮",
})

local function get_undo_seq()
	return vim.fn.undotree().seq_cur
end

keymap.set("n", "u", function()
	local before = get_undo_seq()

	vim.cmd("silent! undo")

	local after = get_undo_seq()

	if after ~= before then
		vim.notify("↶ Undo", vim.log.levels.INFO, {
			title = "編輯歷史",
			timeout = 500,
		})
	else
		vim.notify("已經是最舊的變更", vim.log.levels.WARN, {
			title = "Undo",
			timeout = 800,
		})
	end
end, {
	desc = "Undo",
})

keymap.set("n", "<C-r>", function()
	local before = get_undo_seq()

	vim.cmd("silent! redo")

	local after = get_undo_seq()

	if after ~= before then
		vim.notify("↷ Redo", vim.log.levels.INFO, {
			title = "編輯歷史",
			timeout = 500,
		})
	else
		vim.notify("已經是最新的變更", vim.log.levels.WARN, {
			title = "Redo",
			timeout = 800,
		})
	end
end, {
	desc = "Redo",
})

------------------------------------------------------------------
--- 分割視窗
------------------------------------------------------------------

-- 移動
keymap.set("n", "<C-h>", "<C-w>h", {
	desc = "切到左側視窗",
})
keymap.set("n", "<C-j>", "<C-w>j", {
	desc = "切到下方視窗",
})
keymap.set("n", "<C-k>", "<C-w>k", {
	desc = "切到上方視窗",
})
keymap.set("n", "<C-l>", "<C-w>l", {
	desc = "切到右側視窗",
})

keymap.set("n", "<leader>sv", "<C-w>v", {
	desc = "新增垂直分割",
})
keymap.set("n", "<leader>sh", "<C-w>s", {
	desc = "新增水平分割",
})

------------------------------------------------------------------
--- 單行多行移動
------------------------------------------------------------------

keymap.set("v", "J", ":m '>+1<CR>gv=gv", {
	desc = "向下移動選取內容",
})
keymap.set("v", "K", ":m '<-2<CR>gv=gv", {
	desc = "向上移動選取內容",
})

------------------------------------------------------------------
--- 單行多行移動
------------------------------------------------------------------

local gs = require("gitsigns")

keymap.set("n", "]c", function()
	gs.next_hunk()
end, {
	desc = "跳到下一個 Hunk",
})

keymap.set("n", "[c", function()
	gs.prev_hunk()
end, {
	desc = "跳到上一個 Hunk",
})

keymap.set("n", "<leader>hs", gs.stage_hunk, {
	desc = "只針對目前這一小段修改",
})
keymap.set("n", "<leader>hr", gs.reset_hunk, {
	desc = "還原目前 Hunk",
})
keymap.set("n", "<leader>hp", gs.preview_hunk, {
	desc = "預覽目前修改",
})
keymap.set("n", "<leader>hb", gs.blame_line, {
	desc = "查看行修改者",
})
keymap.set("n", "<leader>hd", gs.diffthis, {
	desc = "和 Git 做 Diff",
})
------------------------------------------------------------------
--- 分頁行為
------------------------------------------------------------------

keymap.set("n", "<C-Right>", "<cmd>BufferLineCycleNext<CR>", {
	desc = "下一個 Buffer",
})

keymap.set("n", "<C-Left>", "<cmd>BufferLineCyclePrev<CR>", {
	desc = "上一個 Buffer",
})

keymap.set("n", "<C-Down>", "<cmd>bdelete<CR>", {
	desc = "關閉當前buffer",
})

------------------------------------------------------------------
--- 分頁行為
------------------------------------------------------------------

keymap.set("n", "<leader>dd", vim.diagnostic.open_float, {
	desc = "顯示診斷",
})

keymap.set("n", "<leader>dl", vim.diagnostic.setloclist, {
	desc = "診斷列表",
})

keymap.set("n", "<leader>dn", function()
	vim.diagnostic.jump({ count = 1 })
end, {
	desc = "下一個診斷",
})

keymap.set("n", "<leader>dp", function()
	vim.diagnostic.jump({ count = -1 })
end, {
	desc = "上一個診斷",
})

------------------------------------------------------------------
--- crates 套件設定
------------------------------------------------------------------

local crates = require("crates")

vim.keymap.set("n", "<leader>cc", crates.update_crate, {
	desc = "更新目前 crate",
})

vim.keymap.set("n", "<leader>cu", crates.upgrade_all_crates, {
	desc = "更新全部 crates",
})

vim.keymap.set("n", "<leader>cv", crates.show_versions_popup, {
	desc = "查看版本",
})

vim.keymap.set("n", "<leader>cd", crates.show_dependencies_popup, {
	desc = "查看依賴",
})
