-- Indentation
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.breakindent = true
vim.o.tabstop = 4
vim.o.softtabstop = 4

-- Line numbers
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.cursorlineopt = "number"

-- Cursor
vim.opt.guicursor = "n-v-c-i:block"

-- Scrolling
vim.o.scrolloff = 10

-- Mouse
vim.o.mouse = ""

-- Whitespace
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Command area
vim.o.cmdheight = 0
vim.o.showmode = false
require("vim._core.ui2").enable({
	msg = { targets = "msg" },
})
vim.opt.messagesopt:append("timeout:3000")
vim.opt.shortmess:append("W")

-- Undo
vim.o.undofile = true

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Save & Exit
vim.o.confirm = true

-- Clipboard
vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

-- Floating windows
vim.o.winborder = "rounded"

-- Title
vim.o.title = true

-- Filetypes
vim.filetype.add({
	pattern = { [".*/sway/.*%.conf"] = "swayconfig" },
})
