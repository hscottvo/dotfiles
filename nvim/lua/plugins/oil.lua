require("oil").setup({
	-- :help oil-config
})

vim.keymap.set("n", "<leader>-", "<cmd>Oil<cr>", { desc = "Open parent directory in Oil" })
