vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
})

local function filename_fmt(str)
	local bash_path = vim.api.nvim_buf_get_name(0):match("^term://.*//%d+:(%S*/bash)$")
	return bash_path or str
end

require("lualine").setup({
	options = {
		theme = { normal = { c = { fg = "#859289" } } },
		section_separators = "",
		component_separators = "",
		ignore_focus = { "TelescopePrompt", "harpoon" },
	},
	sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = {
			"mode",
			{ "filename", path = 1, fmt = filename_fmt },
			"diff",
		},
		lualine_x = {
			"diagnostics",
			"lsp_status",
			"progress",
			"location",
		},
		lualine_y = {},
		lualine_z = {},
	},
})
