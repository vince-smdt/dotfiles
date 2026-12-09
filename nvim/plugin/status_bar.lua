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
	options = { theme = "auto" },
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = { { "filename", path = 1, fmt = filename_fmt } },
		lualine_x = { "lsp_status" },
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})
