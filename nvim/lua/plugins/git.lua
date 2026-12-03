vim.pack.add({
	"https://github.com/dlyongemallo/diffview-plus.nvim",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/kdheepak/lazygit.nvim",
}, { confirm = false })

require("which-key").add({ "<leader>g", group = "Git" })

local function toggle_diffview(kind)
	local lib = require("diffview.lib")
	local view = lib.get_current_view()

	if view and vim.g.diffview_kind == kind then
		vim.cmd("DiffviewClose")
		vim.g.diffview_kind = nil
		return
	end

	if view then
		vim.cmd("DiffviewClose")
	end

	if kind == "diff" then
		vim.cmd("DiffviewOpen")
	elseif kind == "file_history" then
		vim.cmd("DiffviewFileHistory %")
	elseif kind == "repo_history" then
		vim.cmd("DiffviewFileHistory")
	end

	vim.g.diffview_kind = kind
end

vim.keymap.set("n", "<leader>gd", function()
	toggle_diffview("diff")
end, { desc = "Toggle diff view" })

vim.keymap.set("n", "<leader>gh", function()
	toggle_diffview("file_history")
end, { desc = "Toggle file history" })

vim.keymap.set("n", "<leader>gH", function()
	toggle_diffview("repo_history")
end, { desc = "Toggle repo history" })

vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "Open LazyGit" })
