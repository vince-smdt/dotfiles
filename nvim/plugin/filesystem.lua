vim.pack.add({
	{ src = GH .. "stevearc/oil.nvim" },
})

require("oil").setup({
	view_options = {
		show_hidden = true,
	},
})

local function oil_can_resolve_buffer()
	local name = vim.api.nvim_buf_get_name(0)
	local is_url = name:match("^%a%a+:") ~= nil
	local is_oil = name:match("^oil:") ~= nil
	return not is_url or is_oil
end

vim.keymap.set("n", "<leader>e", function()
	if oil_can_resolve_buffer() then
		vim.cmd.Oil()
	else
		require("oil").open(vim.fn.getcwd())
	end
end, { desc = "Open file [E]xplorer" })
