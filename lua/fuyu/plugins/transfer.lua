return {
	"coffebar/transfer.nvim",
	lazy = true,
	cmd = { "TransferInit", "DiffRemote", "TransferUpload", "TransferDownload", "TransferDirDiff", "TransferRepeat" },
	opts = {},
	keys = function()
		local wk = require("which-key")
		wk.add({
			{ "<leader>u", group = "Upload / Download", icon = "" },
			{
				"<leader>ud",
				"<cmd>TransferDownload<cr>",
				desc = "Download from remote server (scp)",
				icon = { color = "green", icon = "󰇚" },
			},
			{
				"<leader>uf",
				"<cmd>DiffRemote<cr>",
				desc = "Diff file with remote server (scp)",
				icon = { color = "green", icon = "" },
			},
			{
				"<leader>ui",
				"<cmd>TransferInit<cr>",
				desc = "Init/Edit Deployment config",
				icon = { color = "green", icon = "" },
			},
			{
				"<leader>ur",
				"<cmd>TransferRepeat<cr>",
				desc = "Repeat transfer command",
				icon = { color = "green", icon = "󰑖" },
			},
			{
				"<leader>uu",
				"<cmd>TransferUpload<cr>",
				desc = "Upload to remote server (scp)",
				icon = { color = "green", icon = "󰕒" },
			},
		})
	end,
	-- keys = {
	-- 	{ "<leader>u", "", desc = "+ transfer" },
	-- 	{ "<leader>ui", "<cmd>TransferInit<cr>", desc = "Init/Edit Deployment config" },
	-- },
	-- require("which-key").add({
	-- 	{ "<leader>u", group = "Upload / Download", icon = "" },
	-- 	{
	-- 		"<leader>ud",
	-- 		"<cmd>TransferDownload<cr>",
	-- 		desc = "Download from remote server (scp)",
	-- 		icon = { color = "green", icon = "󰇚" },
	-- 	},
	-- 	{
	-- 		"<leader>uf",
	-- 		"<cmd>DiffRemote<cr>",
	-- 		desc = "Diff file with remote server (scp)",
	-- 		icon = { color = "green", icon = "" },
	-- 	},
	-- 	{
	-- 		"<leader>ui",
	-- 		"<cmd>TransferInit<cr>",
	-- 		desc = "Init/Edit Deployment config",
	-- 		icon = { color = "green", icon = "" },
	-- 	},
	-- 	{
	-- 		"<leader>ur",
	-- 		"<cmd>TransferRepeat<cr>",
	-- 		desc = "Repeat transfer command",
	-- 		icon = { color = "green", icon = "󰑖" },
	-- 	},
	-- 	{
	-- 		"<leader>uu",
	-- 		"<cmd>TransferUpload<cr>",
	-- 		desc = "Upload to remote server (scp)",
	-- 		icon = { color = "green", icon = "󰕒" },
	-- 	},
	-- }),
}
