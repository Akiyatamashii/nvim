return {
	{
		"Bekaboo/dropbar.nvim",

		opts = {
			bar = {
				enable = function(buf, win)
					if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_win_is_valid(win) then
						return false
					end

					-- 不在浮動視窗或特殊視窗顯示
					if vim.fn.win_gettype(win) ~= "" then
						return false
					end

					local filetype = vim.bo[buf].filetype
					local buftype = vim.bo[buf].buftype

					local excluded_filetypes = {
						TelescopePrompt = true,
						TelescopeResults = true,
						TelescopePreview = true,
						lazy = true,
						notify = true,
						noice = true,
					}

					if excluded_filetypes[filetype] then
						return false
					end

					-- 排除 prompt、nofile 等特殊 buffer
					if buftype ~= "" then
						return false
					end

					-- 避免覆蓋其他插件已設定的 winbar
					if vim.wo[win].winbar ~= "" then
						return false
					end

					return true
				end,
			},
		},
	},
}
