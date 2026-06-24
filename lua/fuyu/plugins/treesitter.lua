local ensure_installed = {
	"bash",
	"c",
	"css",
	"dockerfile",
	"gitignore",
	"html",
	"javascript",
	"json",
	"lua",
	"markdown",
	"markdown_inline",
	"php",
	"phpdoc",
	"query",
	"scala",
	"templ",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = function()
		require("nvim-treesitter").install(ensure_installed):wait(300000)
	end,
	dependencies = {
		"windwp/nvim-ts-autotag",
		"OXY2DEV/markview.nvim",
	},
	config = function()
		require("nvim-ts-autotag").setup({
			opts = {
				enable_close = true,
				enable_rename = true,
				enable_close_on_slash = false,
			},
		})

		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		require("nvim-treesitter").install(ensure_installed)

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("fuyu.treesitter", { clear = true }),
			callback = function(args)
				local bufnr = args.buf
				if pcall(vim.treesitter.start, bufnr) then
					vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})

		local stacks = {}

		local function visual_select(node)
			local sr, sc, er, ec = node:range()
			if er == sr and ec == sc then
				return
			end
			vim.api.nvim_win_set_cursor(0, { sr + 1, sc })
			vim.cmd("normal! v")
			local target_col = ec > 0 and ec - 1 or 0
			vim.api.nvim_win_set_cursor(0, { er + 1, target_col })
		end

		local function init_selection()
			local node = vim.treesitter.get_node()
			if not node then
				return
			end
			stacks[vim.api.nvim_get_current_buf()] = { node }
			visual_select(node)
		end

		local function node_incremental()
			local buf = vim.api.nvim_get_current_buf()
			local stack = stacks[buf]
			if not stack or #stack == 0 then
				return init_selection()
			end
			local parent = stack[#stack]:parent()
			if not parent then
				return
			end
			table.insert(stack, parent)
			visual_select(parent)
		end

		local function node_decremental()
			local buf = vim.api.nvim_get_current_buf()
			local stack = stacks[buf]
			if not stack or #stack <= 1 then
				return
			end
			table.remove(stack)
			visual_select(stack[#stack])
		end

		vim.keymap.set("n", "<C-space>", init_selection, { desc = "TS: start incremental selection" })
		vim.keymap.set("x", "<C-space>", node_incremental, { desc = "TS: grow selection" })
		vim.keymap.set("x", "<BS>", node_decremental, { desc = "TS: shrink selection" })
	end,
}
