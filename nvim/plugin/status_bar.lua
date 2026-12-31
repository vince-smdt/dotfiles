vim.pack.add({
	{ src = GH .. "nvim-lualine/lualine.nvim" },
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
		refresh = { refresh_time = 50 },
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
