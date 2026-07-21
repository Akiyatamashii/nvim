return {
	{
		"stevearc/oil.nvim",

		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		opts = {
			default_file_explorer = true,
			view_options = {
				show_hidden = true,
			},
		},

		keys = {
			{
				"-",
				"<cmd>Oil<cr>",
				desc = "開啟父目錄",
			},
		},
	},
}
