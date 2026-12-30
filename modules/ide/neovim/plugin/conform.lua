require("conform").setup({
	default_format_opt = { lsp_format = "fallback" },
	-- format_after_save = { lsp_format = "fallback" },
	formatters_by_ft = {
		_ = { "squeeze_blank", "trim_whitespace", "trim_newlines" },
		astro = { "prettier" },
		nix = { "nixfmt" },
		python = { "ruff_organize_imports", "ruff_format" },
		svelte = { "prettier" },
		cpp = { "clang-format" },
		c = { "clang-format" },
		lua = { "stylua" },
		ruby = { "rubocop" },
		qml = { "qmlformat" },
	},

	format_on_save = function(bufnr)
		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end
		return { timeout = 500, lsp_format = "fallback" }
	end,

	log_level = vim.log.levels.INFO,
})

vim.api.nvim_create_user_command("FormatDisable", function(opts)
	if opts.bang then
		vim.b.disable_autoformat = true
	else
		vim.g.disable_autoformat = true
	end
	vim.notify("Autoformat disabled" .. (opts.bang and " (buffer)" or " (global)"), vim.log.levels.WARN)
end, { desc = "Disable autoformat-on-save", bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
	vim.b.disable_autoformat = false
	vim.g.disable_autoformat = false
	vim.notify("Autoformat enabled", vim.log.levels.INFO)
end, { desc = "Re-enable autoformat-on-save" })
