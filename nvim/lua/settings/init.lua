-- line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- tabs
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true

-- appearance
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes:1"
vim.opt.winborder = "rounded"
vim.opt.cursorline = true
vim.opt.scrolloff = 8

-- navigation
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")

vim.keymap.set("n", "<C-k>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-f>", "<cmd>cfirst<CR>zz")
vim.keymap.set("n", "<C-l>", "<cmd>clast<CR>zz")

vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
	callback = function()
		vim.hl.on_yank({
			higroup = "Visual",
			timeout = 200,
		})
	end,
})
