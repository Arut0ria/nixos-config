vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
		vim.bo.indentexpr = "v:lua require'nvim-treesitter'.indentexpr()"
		-- vim.bo.foldexpr("v:lua.vim.treesitter.foldexpr()")
	end,
})
