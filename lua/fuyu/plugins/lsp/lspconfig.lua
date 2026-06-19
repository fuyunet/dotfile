return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
	},
	config = function()
		local cmp_nvim_lsp = require("cmp_nvim_lsp")
		local keymap = vim.keymap
		local snacks = require("snacks")

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				local opts = { buffer = ev.buf, silent = true }
				opts.desc = "Show LSP references"
				keymap.set("n", "gR", snacks.picker.lsp_references, opts)
				opts.desc = "Go to declaration"
				keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
				opts.desc = "Show LSP definitions"
				keymap.set("n", "gd", snacks.picker.lsp_definitions, opts)
				opts.desc = "Show LSP implementations"
				keymap.set("n", "gi", snacks.picker.lsp_implementations, opts)
				opts.desc = "Show LSP type definitions"
				keymap.set("n", "gt", snacks.picker.lsp_type_definitions, opts)
				opts.desc = "See available code actions"
				keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
				opts.desc = "Smart rename"
				keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
				opts.desc = "Show buffer diagnostics"
				keymap.set("n", "<leader>D", snacks.picker.diagnostics_buffer, opts)
				opts.desc = "Show line diagnostics"
				keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				-- opts.desc = "Go to previous diagnostic"
				-- keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
				-- opts.desc = "Go to next diagnostic"
				-- keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
				opts.desc = "Show documentation for what is under cursor"
				keymap.set("n", "K", vim.lsp.buf.hover, opts)
				opts.desc = "Restart LSP"
				keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts)
			end,
		})

		local capabilities = cmp_nvim_lsp.default_capabilities()

		vim.diagnostic.config({
			signs = {
				active = true,
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.INFO] = "󰠠 ",
					[vim.diagnostic.severity.HINT] = " ",
				},
			},
			virtual_text = true,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
		})

		-- vim.lsp.config("tsgo", {
		-- 	capabilities = capabilities,
		-- 	filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
		-- })
		-- vim.lsp.enable("tsgo")

		vim.lsp.config("tailwindcss", {
			capabilities = capabilities,
			settings = {
				tailwindCSS = {
					includeLanguages = {
						elixir = "html-eex",
						eelixir = "html-eex",
						heex = "html-eex",
					},
				},
			},
		})
		vim.lsp.enable("tailwindcss")

		vim.lsp.config("eslint", {
			capabilities = capabilities,
			on_attach = require("fuyu.plugins.lsp.servers.eslint").on_attach,
			settings = require("fuyu.plugins.lsp.servers.eslint").settings,
		})
		vim.lsp.enable("eslint")

		vim.lsp.config("svelte", {
			capabilities = capabilities,
			-- on_attach = function(client, bufnr)
			-- 	vim.api.nvim_create_autocmd("BufWritePost", {
			-- 		pattern = { "*.js", "*.ts" },
			-- 		callback = function(ctx)
			-- 			if ctx.file and client.notify then
			-- 				client.notify("$/onDidChangeTsOrJsFile", { uri = vim.uri_from_fname(ctx.file) })
			-- 			end
			-- 		end,
			-- 		group = vim.api.nvim_create_augroup("LspSvelteFix", { clear = true }),
			-- 		buffer = bufnr,
			-- 	})
			-- end,
		})
		vim.lsp.enable("svelte")

		vim.lsp.config("graphql", {
			capabilities = capabilities,
			filetypes = { "graphql", "gql", "svelte", "typescriptreact", "javascriptreact" },
		})
		vim.lsp.enable("graphql")

		vim.lsp.config("emmet_ls", {
			capabilities = capabilities,
			filetypes = {
				"html",
				"typescriptreact",
				"javascriptreact",
				"css",
				"sass",
				"scss",
				"less",
				"svelte",
			},
		})
		vim.lsp.enable("emmet_ls")

		vim.lsp.config("lua_ls", {
			capabilities = capabilities,
			-- settings = {
			-- 	Lua = {
			-- 		runtime = { version = "LuaJIT" },
			-- 		diagnostics = { globals = { "vim" } },
			-- 		workspace = {
			-- 			library = vim.api.nvim_get_runtime_file("", true),
			-- 			checkThirdParty = false,
			-- 		},
			-- 		completion = { callSnippet = "Replace" },
			-- 		telemetry = { enable = false },
			-- 	},
			-- },
		})
		vim.lsp.enable("lua_ls")
	end,
}
