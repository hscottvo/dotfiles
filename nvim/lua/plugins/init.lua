-- List plugin Git URLs here, with dependencies before the plugins that use them.
vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
}, { confirm = false })

-- Load each plugin's setup and mappings after the packages are available.
require("plugins.oil")
