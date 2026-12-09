vim.pack.add({
	{ src = GH .. "tpope/vim-fugitive" },
	{ src = GH .. "lewis6991/gitsigns.nvim" },
	{ src = GH .. "idanarye/vim-merginal" },
})

vim.keymap.set("n", "<leader>gs", function()
	vim.cmd.Git()
	vim.cmd.only()
end, { desc = "Git: Status" })

vim.keymap.set("n", "<leader>gm", function()
	vim.cmd.Merginal()
	vim.cmd.only()
end, { desc = "Git: Merginal" })

vim.keymap.set("n", "<leader>gb", function()
	vim.cmd("G blame")
end, { desc = "Git: Blame" })

vim.keymap.set("n", "<leader>gd", function()
	vim.cmd("Gdiffsplit")
end, { desc = "Git: Diff" })

vim.keymap.set("n", "<leader>gpl", function()
	vim.cmd("G pull")
end, { desc = "Git: Pull" })

vim.keymap.set("n", "<leader>gps", function()
	vim.cmd("G push")
end, { desc = "Git: Push" })

local gitsigns = require("gitsigns")

gitsigns.setup({
	signs = {
		add = { text = "+" },
		change = { text = "~" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
	},
})
