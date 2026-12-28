-- Highlight text when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op()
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

-- Set title to "nt <program> <cwd>" in terminal buffers (parsed by kitty/tab_bar.py)
local function terminal_title()
	-- 8th field of stat is the terminal's foreground process group
	local stat = vim.fn.readfile("/proc/" .. vim.b.terminal_job_pid .. "/stat")[1]
	local proc = "/proc/" .. stat:match("^.*%) %S+ %S+ %S+ %S+ %S+ (%d+)")
	local program = vim.fn.readfile(proc .. "/comm")[1]
	local cwd = vim.uv.fs_readlink(proc .. "/cwd") or "" -- unreadable for other users' processes, e.g. sudo
	return ("nt %s %s"):format(program, cwd)
end

local function update_title()
	local title = "nvim"
	if vim.bo.buftype == "terminal" then
		local ok, result = pcall(terminal_title) -- fails if the process just exited
		title = ok and result or title
	end
	vim.o.titlestring = title:gsub("%%", "%%%%")
end

update_title()
vim.api.nvim_create_autocmd({ "BufEnter", "TermOpen" }, {
	group = vim.api.nvim_create_augroup("title", { clear = true }),
	callback = update_title,
})
-- No event fires when a program starts inside the terminal, so poll
vim.fn.timer_start(1000, update_title, { ["repeat"] = -1 })
