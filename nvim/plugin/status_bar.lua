vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
})

local function filename_fmt(str)
	if vim.bo.buftype == "terminal" then
		return ""
	end
	return str
end

require("lualine").setup({
	options = {
		section_separators = "",
		component_separators = "",
		ignore_focus = { "TelescopePrompt", "harpoon" },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = {},
		lualine_c = { { "filename", path = 1, fmt = filename_fmt } },
		lualine_x = { "lsp_status" },
		lualine_y = {},
		lualine_z = {},
	},
})
