vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

require("plugins.lsp.rust-analyzer")
require("plugins.lsp.lua-ls")
