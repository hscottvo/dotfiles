return function(name)
	local config = assert(vim.lsp.config[name], "Unknown LSP config: " .. name)
	local cmd = config.cmd
	if type(cmd) == "table" and vim.fn.executable(cmd[1]) == 0 then
		return
	end

	vim.lsp.enable(name)
end
