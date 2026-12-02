vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
}, { confirm = false })

require("oil").setup({})

vim.keymap.set("n", "<leader>-", "<cmd>Oil<cr>", { desc = "Open parent directory in Oil" })
