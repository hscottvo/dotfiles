vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name ~= "nvim-treesitter" or ev.data.kind ~= "update" then
			return
		end

		if not ev.data.active then
			vim.cmd.packadd("nvim-treesitter")
		end

		vim.cmd("TSUpdate")
	end,
})

vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
}, { confirm = false })

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

require("nvim-treesitter").install({
	"javascript",
	"lua",
	"rust",
})

return {
	"treesitter",
}
