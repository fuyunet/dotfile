local M = {}

local on_attach = function(client, bufnr)
	client.server_capabilities.documentFormattingProvider = true

	vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
end

M.on_attach = on_attach

M.settings = {
	codeActionOnSave = {
		enable = false,
		mode = "all",
	},
	-- options = {
	-- 	flags = { "unstable_native_nodejs_ts_config" },
	-- },
	-- execArgv = { "--experimental-strip-types" },
}

return M
