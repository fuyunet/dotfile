return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier", stop_after_first = true },
				typescript = { "prettier", stop_after_first = true },
				javascriptreact = { "prettier", stop_after_first = true },
				typescriptreact = { "prettier", stop_after_first = true },
				svelte = { "prettier", stop_after_first = true },
				css = { "prettier", stop_after_first = true },
				html = { "prettier", stop_after_first = true },
				json = { "prettier", stop_after_first = true },
				yaml = { "prettier", stop_after_first = true },
				markdown = { "prettier", stop_after_first = true },
				graphql = { "prettier", stop_after_first = true },
				liquid = { "prettier", stop_after_first = true },
				lua = { "stylua" },
				go = { "prettier", stop_after_first = true },
				rust = { "prettier", stop_after_first = true },
				php = { "easy-coding-standard" },
				python = { "black" }, -- isort could be used too
			},
		format_on_save = {
			-- lsp_fallback = true,
			lsp_format = "first",
			async = false,
			-- ESLint's "fix all" (especially with type-aware @typescript-eslint
			-- rules) can easily exceed a couple of seconds on the first save
			-- after the server starts. Give it a generous budget.
			timeout_ms = 8000,
			filter = function(client)
				return client.name == "eslint"
			end,
		},
	})

	vim.keymap.set({ "n", "v" }, "<leader>mp", function()
		conform.format({
			lsp_fallback = true,
			async = false,
			timeout_ms = 8000,
		})
	end, { desc = "Format file or range (in visual mode)" })
	end,
}
