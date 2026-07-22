return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},

	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},

		opts = {
			ensure_installed = {
				-- Lua / Neovim
				"lua_ls",

				-- Python
				"pyright",

				-- Rust
				"rust_analyzer",

				-- Web
				"ts_ls",
				"svelte",
				"html",
				"cssls",
				"jsonls",

				-- 其他常用語言
				"clangd",
			},

			-- Mason 安裝完成後，自動 vim.lsp.enable()
			automatic_enable = {
				exclude = {
					"rust_analyzer",
				},
			},
		},

		config = function(_, opts)
			require("mason-lspconfig").setup(opts)

			--------------------------------------------------
			-- blink.cmp 提供給 LSP 的補全能力
			--------------------------------------------------
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			--------------------------------------------------
			-- 所有 LSP 共用設定
			--------------------------------------------------
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			--------------------------------------------------
			-- Lua
			--------------------------------------------------
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
						},

						workspace = {
							checkThirdParty = false,
							library = {
								vim.env.VIMRUNTIME,
							},
						},

						diagnostics = {
							globals = {
								"vim",
							},
						},

						completion = {
							callSnippet = "Replace",
						},

						telemetry = {
							enable = false,
						},
					},
				},
			})

			--------------------------------------------------
			-- Python
			--------------------------------------------------
			vim.lsp.config("pyright", {
				settings = {
					python = {
						analysis = {
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "workspace",
						},
					},
				},
			})

			--------------------------------------------------
			-- TypeScript / JavaScript
			--------------------------------------------------
			vim.lsp.config("ts_ls", {
				settings = {
					typescript = {
						inlayHints = {
							includeInlayParameterNameHints = "all",
							includeInlayParameterNameHintsWhenArgumentMatchesName = false,
							includeInlayFunctionParameterTypeHints = true,
							includeInlayVariableTypeHints = true,
							includeInlayPropertyDeclarationTypeHints = true,
							includeInlayFunctionLikeReturnTypeHints = true,
							includeInlayEnumMemberValueHints = true,
						},
					},

					javascript = {
						inlayHints = {
							includeInlayParameterNameHints = "all",
							includeInlayFunctionParameterTypeHints = true,
							includeInlayVariableTypeHints = true,
							includeInlayPropertyDeclarationTypeHints = true,
							includeInlayFunctionLikeReturnTypeHints = true,
							includeInlayEnumMemberValueHints = true,
						},
					},
				},
			})

			--------------------------------------------------
			-- Svelte
			--------------------------------------------------
			vim.lsp.config("svelte", {
				settings = {
					svelte = {
						plugin = {
							svelte = {
								defaultScriptLanguage = "ts",
							},
						},
					},
				},
			})
		end,
	},
}
