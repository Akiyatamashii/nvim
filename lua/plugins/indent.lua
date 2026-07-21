return {
	-- 彩色括號：()、[]、{}
	{
		"HiPhish/rainbow-delimiters.nvim",

		event = {
			"BufReadPost",
			"BufNewFile",
		},

		config = function()
			local rainbow_delimiters = require("rainbow-delimiters")

			vim.g.rainbow_delimiters = {
				strategy = {
					[""] = rainbow_delimiters.strategy["global"],
					vim = rainbow_delimiters.strategy["local"],
				},

				query = {
					[""] = "rainbow-delimiters",
					lua = "rainbow-blocks",
				},

				highlight = {
					"RainbowDelimiterRed",
					"RainbowDelimiterYellow",
					"RainbowDelimiterBlue",
					"RainbowDelimiterOrange",
					"RainbowDelimiterGreen",
					"RainbowDelimiterViolet",
					"RainbowDelimiterCyan",
				},
			}
		end,
	},

	-- 彩色縮排線
	{
		"lukas-reineke/indent-blankline.nvim",

		main = "ibl",

		event = {
			"BufReadPost",
			"BufNewFile",
		},

		opts = {
			indent = {
				char = "│",

				highlight = {
					"RainbowIndentRed",
					"RainbowIndentYellow",
					"RainbowIndentBlue",
					"RainbowIndentOrange",
					"RainbowIndentGreen",
					"RainbowIndentViolet",
					"RainbowIndentCyan",
				},
			},

			whitespace = {
				remove_blankline_trail = false,
			},

			-- 交給 mini.indentscope 處理
			scope = {
				enabled = false,
			},

			exclude = {
				filetypes = {
					"help",
					"dashboard",
					"alpha",
					"lazy",
					"mason",
					"notify",
					"oil",
					"TelescopePrompt",
					"TelescopeResults",
					"terminal",
				},

				buftypes = {
					"terminal",
					"nofile",
					"quickfix",
					"prompt",
				},
			},
		},
	},

	-- 顯示目前游標所在 Scope
	{
		"nvim-mini/mini.indentscope",

		version = false,

		event = {
			"BufReadPost",
			"BufNewFile",
		},

		config = function()
			local indentscope = require("mini.indentscope")

			indentscope.setup({
				symbol = "┃",

				options = {
					try_as_border = true,
				},

				draw = {
					animation = indentscope.gen_animation.none(),
				},
			})
		end,

		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"help",
					"dashboard",
					"alpha",
					"lazy",
					"mason",
					"notify",
					"oil",
					"TelescopePrompt",
					"TelescopeResults",
				},

				callback = function()
					vim.b.miniindentscope_disable = true
				end,
			})
		end,
	},

	-- 顏色設定
	{
		"nvim-lua/plenary.nvim",

		lazy = true,

		init = function()
			local function set_rainbow_highlights()
				local colors = {
					red = "#E06C75",
					yellow = "#E5C07B",
					blue = "#61AFEF",
					orange = "#D19A66",
					green = "#98C379",
					violet = "#C678DD",
					cyan = "#56B6C2",
				}

				-- 括號顏色
				vim.api.nvim_set_hl(0, "RainbowDelimiterRed", {
					fg = colors.red,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", {
					fg = colors.yellow,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterBlue", {
					fg = colors.blue,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterOrange", {
					fg = colors.orange,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterGreen", {
					fg = colors.green,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterViolet", {
					fg = colors.violet,
				})

				vim.api.nvim_set_hl(0, "RainbowDelimiterCyan", {
					fg = colors.cyan,
				})

				-- 縮排線顏色
				vim.api.nvim_set_hl(0, "RainbowIndentRed", {
					fg = colors.red,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentYellow", {
					fg = colors.yellow,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentBlue", {
					fg = colors.blue,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentOrange", {
					fg = colors.orange,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentGreen", {
					fg = colors.green,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentViolet", {
					fg = colors.violet,
					nocombine = true,
				})

				vim.api.nvim_set_hl(0, "RainbowIndentCyan", {
					fg = colors.cyan,
					nocombine = true,
				})

				-- mini.indentscope 當前作用域
				vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", {
					fg = colors.cyan,
					bold = true,
					nocombine = true,
				})
			end

			set_rainbow_highlights()

			-- 切換主題後重新套用，避免顏色被 ColorScheme 蓋掉
			vim.api.nvim_create_autocmd("ColorScheme", {
				callback = set_rainbow_highlights,
			})
		end,
	},
}
