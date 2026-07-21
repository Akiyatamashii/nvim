vim.api.nvim_create_autocmd({
	"InsertLeave",
}, {
	callback = function()
		if
			vim.bo.modified
			and vim.bo.buftype == ""
			and vim.bo.modifiable
			and not vim.bo.readonly
			and vim.fn.expand("%") ~= ""
		then
			vim.cmd("silent! write")
		end
	end,
})
