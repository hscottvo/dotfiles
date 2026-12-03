vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
}, { confirm = false })

require("telescope").setup({})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, {
	desc = "Find files",
})

vim.keymap.set("n", "<leader>fw", builtin.live_grep, {
	desc = "Search text",
})

vim.keymap.set("n", "<leader>fb", builtin.buffers, {
	desc = "Find buffers",
})

vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
	desc = "Find help",
})

require("which-key").add({ "<leader>f", group = "Find" })
