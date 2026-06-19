return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		-- import mason
		local mason = require("mason")

		-- import mason-lspconfig
		local mason_lspconfig = require("mason-lspconfig")

		local mason_tool_installer = require("mason-tool-installer")

		-- enable mason and configure icons
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		mason_lspconfig.setup({
			-- list of servers for mason to install
			ensure_installed = {
				"ts_ls", -- typescript
				-- "tsgo", -- typescript
				"eslint", -- typescript
				"html", -- html
				"cssls", -- css
				"tailwindcss", -- tailwind
				"lua_ls", -- lua
				"emmet_ls", -- emmet
				"intelephense", -- php
				-- "pyright", -- python
			},
		})

		mason_tool_installer.setup({
			ensure_installed = {
				"prettier", -- prettier formatter
				"prettierd", -- prettier but faster
				"stylua", -- lua formatter
				"flake8", -- python linter
				-- "pylint", -- python linter
				-- "black", -- python formatter
				-- "eslint_d", -- js/ts linter
				"phpstan", -- php linter
				"easy-coding-standard", -- php formatter
			},
		})
	end,
}
