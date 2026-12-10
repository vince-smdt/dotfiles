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

local function async_git(cmd)
	local buf = vim.api.nvim_get_current_buf()
	vim.async.run(function()
		local res = vim.async.await(3, vim.system, { "git", cmd }, { text = true })
		vim.async.await(vim.schedule)
		vim.notify(vim.trim(res.stdout .. res.stderr), res.code ~= 0 and vim.log.levels.ERROR or nil)
		vim.fn.FugitiveDidChange(buf)
	end)
end

vim.keymap.set("n", "<leader>gpl", function()
	async_git("pull")
end, { desc = "Git: Pull" })

vim.keymap.set("n", "<leader>gps", function()
	async_git("push")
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
