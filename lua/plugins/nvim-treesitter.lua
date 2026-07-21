return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	lazy = false,

	config = function()
		local treesitter = require("nvim-treesitter")

		treesitter.setup({})

		treesitter.install({
			"lua",
			"vim",
			"vimdoc",
			"rust",
			"cpp",
			"c",
			"python",
			"javascript",
			"typescript",
			"html",
			"css",
			"svelte",
			"json",
			"yaml",
			"toml",
			"bash",
			"markdown",
			"markdown_inline",
		})

		vim.api.nvim_create_autocmd("FileType", {
			desc = "啟用 Treesitter 高亮",

			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
