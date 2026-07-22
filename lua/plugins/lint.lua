return {
	"mfussenegger/nvim-lint",

	event = {
		"BufReadPre",
		"BufNewFile",
	},

	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			lua = {
				"selene",
			},

			python = {
				"ruff",
			},

			javascript = {
				"eslint_d",
			},

			javascriptreact = {
				"eslint_d",
			},

			typescript = {
				"eslint_d",
			},

			typescriptreact = {
				"eslint_d",
			},

			svelte = {
				"eslint_d",
			},

			sh = {
				"shellcheck",
			},

			markdown = {
				"markdownlint",
			},
		}

		local lint_group = vim.api.nvim_create_augroup("nvim-lint", { clear = true })

		vim.api.nvim_create_autocmd({
			"BufWritePost",
			"BufReadPost",
			"InsertLeave",
		}, {
			group = lint_group,

			callback = function()
				lint.try_lint()
			end,
		})

		vim.keymap.set("n", "<leader>ll", function()
			lint.try_lint()
		end, {
			desc = "執行 Lint",
		})
	end,
}
