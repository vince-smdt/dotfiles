vim.pack.add({
	{ src = GH .. "max397574/better-escape.nvim" },
})

local function escape_insert()
	if vim.bo.filetype == "TelescopePrompt" then
		return "<cmd>lua require('telescope.actions').close(vim.api.nvim_get_current_buf())<cr>"
	end
	return "<Esc>"
end

local function escape_normal()
	if vim.bo.filetype == "harpoon" then
		return "<cmd>lua require('harpoon.buffer').run_toggle_command('Esc')<cr>"
	end
	return "k"
end

local function paste()
	vim.schedule(function()
		vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
	end)
end

require("better_escape").setup({
	mappings = {
		i = { j = { k = escape_insert, v = paste } },
		t = { j = { v = paste } },
		n = { j = { k = escape_normal } },
	},
})
