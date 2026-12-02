vim.pack.add({
	"https://github.com/catppuccin/nvim",
}, { confirm = false })

require("catppuccin").setup({
	flavour = "macchiato",
	transparent_background = true,
})

vim.cmd.colorscheme("catppuccin")
