local group = vim.api.nvim_create_augroup("user-lsp-config", {
	clear = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = group,

	callback = function(event)
		local buffer = event.buf

		local function map(mode, lhs, rhs, description)
			vim.keymap.set(mode, lhs, rhs, {
				buffer = buffer,
				silent = true,
				desc = "LSP: " .. description,
			})
		end

		-- 跳轉
		map("n", "gd", vim.lsp.buf.definition, "前往定義")
		map("n", "gD", vim.lsp.buf.declaration, "前往宣告")
		map("n", "gi", vim.lsp.buf.implementation, "前往實作")
		map("n", "gr", vim.lsp.buf.references, "尋找引用")
		map("n", "gy", vim.lsp.buf.type_definition, "前往型別定義")

		-- 資訊
		map("n", "K", vim.lsp.buf.hover, "顯示文件")
		map("i", "<C-k>", vim.lsp.buf.signature_help, "函式簽名")

		-- 修改
		map("n", "<leader>rn", vim.lsp.buf.rename, "重新命名")
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "程式碼動作")

		-- 格式化
		map({ "n", "v" }, "<leader>lf", function()
			vim.lsp.buf.format({
				async = true,
			})
		end, "格式化")

		-- Inlay hints
		if vim.lsp.inlay_hint then
			map("n", "<leader>lh", function()
				local enabled = vim.lsp.inlay_hint.is_enabled({
					bufnr = buffer,
				})

				vim.lsp.inlay_hint.enable(not enabled, {
					bufnr = buffer,
				})
			end, "切換 Inlay Hint")
		end
	end,
})

vim.lsp.config("rust_analyzer", {
    settings = {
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
})

vim.lsp.enable("rust_analyzer")
