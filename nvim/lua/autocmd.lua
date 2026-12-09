-- Highlight text when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Only enable relative line numbers in terminal when in normal mode
local grp = vim.api.nvim_create_augroup("TermNumbers", { clear = true })
vim.api.nvim_create_autocmd("TermOpen", {
	group = grp,
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})
vim.api.nvim_create_autocmd("TermLeave", {
	group = grp,
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})
vim.api.nvim_create_autocmd("TermEnter", {
	group = grp,
	callback = function()
		vim.wo.number = false
		vim.wo.relativenumber = false
	end,
})

-- Enable relative line numbers in vim-merginal window
vim.api.nvim_create_autocmd("FileType", {
	pattern = "merginal",
	callback = function()
		vim.wo.number = true
		vim.wo.relativenumber = true
	end,
})
