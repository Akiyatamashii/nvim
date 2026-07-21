return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		cmd = "Telescope",

		keys = {
			{
				"<leader>ff",
				"<cmd>Telescope find_files<cr>",
				desc = "搜尋檔案",
			},
			{
				"<leader>fg",
				"<cmd>Telescope live_grep<cr>",
				desc = "搜尋專案文字",
			},
			{
				"<leader>fb",
				"<cmd>Telescope buffers<cr>",
				desc = "搜尋已開啟檔案",
			},
			{
				"<leader>fr",
				"<cmd>Telescope oldfiles<cr>",
				desc = "最近開啟檔案",
			},
		},

		opts = {
			defaults = {
				mappings = {
					i = {
						["<C-j>"] = "move_selection_next",
						["<C-k>"] = "move_selection_previous",
					},
				},
			},
		},
	},
}
