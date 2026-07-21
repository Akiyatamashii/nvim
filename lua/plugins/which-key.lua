return {
	"folke/which-key.nvim",
	event = "VeryLazy",
    ---@y
	opts = {
		preset = "classie",
		win = {
			border = "rounded",
			height = 5,
			width = { min = 120, max = 150 },
			row = math.huge,
			col = 0.5,
			padding = { 1, 1 },
		},
		layout = {
			width = { min = 10, max = 20 },
			spacing = 3,
			align = "center",
		},
	},
}
