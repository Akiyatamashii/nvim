return {
	"vyfor/cord.nvim",

	enabled = function()
		return vim.env.NVIM_SERVER ~= "1"
	end,

	---@module "cord"
	---@type CordConfig
	opts = {
		editor = {
			client = "neovim",
			tooltip = "Neovim",
		},
		display = {
			theme = "catppuccin",
			swap_fields = true,
		},
	},
}
