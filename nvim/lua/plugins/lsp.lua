vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
}, { confirm = false })

require("plugins.lsp.rust-analyzer")
require("plugins.lsp.lua-ls")

vim.keymap.set("n", "<leader>-", "<cmd>Oil<cr>", { desc = "Open parent directory in Oil" })
vim.keymap.set("n", "grn", "<cmd>lua vim.lsp.buf.rename()<cr>", { desc = "Rename" })
vim.keymap.set("n", "gra", "<cmd> lua vim.lsp.buf.code_action()<cr>", { desc = "Code Action" })
vim.keymap.set("n", "grf", "<cmd>lua vim.diagnostic.open_float()<cr>", { desc = "Hover" })
vim.keymap.set("n", "grd", "<cmd>lua vim.lsp.buf.definition()<cr>", { desc = "Definition" })
vim.keymap.set("n", "grD", "<cmd>lua vim.lsp.buf.declaration()<cr>", { desc = "Declaration" })
vim.keymap.set("n", "gri", "<cmd>lua vim.lsp.buf.implementation()<cr>", { desc = "Implementation" })
vim.keymap.set("n", "grt", "<cmd>lua vim.lsp.buf.type_definition()<cr>", { desc = "Type Definition" })
vim.keymap.set("n", "grr", "<cmd>lua vim.lsp.buf.references()<cr>", { desc = "References" })
vim.keymap.set("n", "grs", "<cmd>lua vim.lsp.buf.signature_help()<cr>", { desc = "Signature Help" })
vim.keymap.set("n", "grT", "<cmd>lua vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())<cr>", {
	desc = "Toggle Inlay Hints",
})
vim.keymap.set("n", "grz", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, {
	desc = "Toggle Diagnostics",
})
