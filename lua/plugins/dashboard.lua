return {
	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",

		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		config = function()
			require("dashboard").setup({
				theme = "doom",

				config = {
					header = {
						"",
						"███╗   ██╗██╗   ██╗██╗███╗   ███╗",
						"████╗  ██║██║   ██║██║████╗ ████║",
						"██╔██╗ ██║██║   ██║██║██╔████╔██║",
						"██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
						"██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
						"╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
						"",
					},

					center = {
						{
							icon = "󰈞  ",
							desc = "Find File      尋找檔案",
							key = "f",
							action = "Telescope find_files",
						},
						{
							icon = "󰱼  ",
							desc = "Search Text    搜尋文字",
							key = "g",
							action = "Telescope live_grep",
						},
						{
							icon = "󰋚  ",
							desc = "Recent Files   最近檔案",
							key = "r",
							action = "Telescope oldfiles",
						},
						{
							icon = "  ",
							desc = "Configuration  編輯設定",
							key = "c",
							action = "edit $MYVIMRC",
						},
						{
							icon = "󰒲  ",
							desc = "Lazy Plugins   插件管理",
							key = "l",
							action = "Lazy",
						},
						{
							icon = "󰩈  ",
							desc = "Quit Neovim    離開",
							key = "q",
							action = "qa",
						},
					},

					footer = {
						"",
						"今天也寫點漂亮的程式吧 ✦",
					},
				},
			})
		end,
	},
}
