vim.pack.add({
	"https://github.com/Borber/hop.nvim",
}, { confirm = false })

require("hop").setup()

vim.keymap.set("n", "<leader>h", "<cmd>HopWord<cr>", {
	desc = "Hop to word",
})
