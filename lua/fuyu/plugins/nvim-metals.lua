return {
	"scalameta/nvim-metals",
	ft = { "scala", "sbt", "java" },
	opts = function()
		local metals_config = require("metals").bare_config()

		metals_config.settings = {
			showImplicitArguments = true,
			excludedPackages = { "akka.actor.typed.javadsl", "com.github.swagger.akka.javadsl" },
		}

		metals_config.init_options.statusBarProvider = "off"
		metals_config.capabilities = require("cmp_nvim_lsp").default_capabilities()

		metals_config.on_attach = function(client, bufnr)
			-- your on_attach function
			local opts = { buffer = bufnr, silent = true }

			opts.desc = "Metals Organize Imports"
			vim.keymap.set("n", "<leader>mo", function()
				require("metals").organize_imports()
			end, opts)

			opts.desc = "Toggle Metals Logs"
			vim.keymap.set("n", "<leader>ml", function()
				require("metals").toggle_logs()
			end, opts)
		end

		return metals_config
	end,
	config = function(self, metals_config)
		local nvim_metals_group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			pattern = self.ft,
			callback = function()
				require("metals").initialize_or_attach(metals_config)
			end,
			group = nvim_metals_group,
		})
	end,
}
