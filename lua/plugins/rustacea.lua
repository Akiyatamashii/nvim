return {
	"mrcjkb/rustaceanvim",
	version = "^6",
	ft = { "rust" },

	opts = {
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
	},
}
