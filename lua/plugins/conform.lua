return {
	"stevearc/conform.nvim",

	event = {
		"BufReadPre",
		"BufNewFile",
	},

	keys = {
		{
			"<leader>F",
			function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end,
			mode = { "n", "v" },
			desc = "格式化程式碼",
		},
	},

	opts = {
		formatters_by_ft = {
			lua = {
				"stylua",
			},

			rust = {
				"rustfmt",
			},

			c = {
				"clang-format",
			},

			cpp = {
				"clang-format",
			},

			python = {
				"ruff_format",
			},

			javascript = {
				"prettier",
			},

			javascriptreact = {
				"prettier",
			},

			typescript = {
				"prettier",
			},

			typescriptreact = {
				"prettier",
			},

			svelte = {
				"prettier",
			},

			html = {
				"prettier",
			},

			css = {
				"prettier",
			},

			json = {
				"prettier",
			},

			yaml = {
				"prettier",
			},

			markdown = {
				"prettier",
			},

			sh = {
				"shfmt",
			},
		},

		format_on_save = {
			timeout_ms = 1000,
			lsp_format = "fallback",
		},
	},
}
