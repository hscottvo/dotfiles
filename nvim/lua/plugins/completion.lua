vim.pack.add({
	{
		src = "https://github.com/saghen/blink.cmp",
		version = "v1.10.2",
	},
	"https://github.com/windwp/nvim-autopairs",
}, { confirm = false })

require("blink.cmp").setup({
	keymap = {
		preset = "default",
	},
})

require("nvim-autopairs").setup({
	check_ts = true,
})
