local hooks = require("ibl.hooks")

require("ibl").setup({
	scope = {
		enabled = true,
	},
})

hooks.register("WHITESPACE", hooks.builtin.hide_first_space_indent_level)
