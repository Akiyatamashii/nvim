return {
	"mrcjkb/rustaceanvim",

	lazy = false,

	init = function()
		vim.g.rustaceanvim = {
			server = {
				default_settings = {
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
						},

						check = {
							command = "clippy",
						},

						procMacro = {
							enable = true,
						},

						inlayHints = {
							bindingModeHints = {
								enable = true,
							},

							closureReturnTypeHints = {
								enable = "always",
							},

							lifetimeElisionHints = {
								enable = "skip_trivial",
								useParameterNames = true,
							},
						},
					},
				},
			},
		}
	end,
}
