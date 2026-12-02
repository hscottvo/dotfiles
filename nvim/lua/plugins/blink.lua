vim.pack.add({
	{
		src = "https://github.com/saghen/blink.cmp",
		version = "v1.10.2",
	},
})

local blink = require("blink.cmp")

blink.setup({
	keymap = {
		preset = "default",
	},
})
