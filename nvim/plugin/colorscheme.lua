vim.pack.add({
	{ src = GH .. "sainnhe/everforest" },
})

vim.g.everforest_background = "medium"
vim.g.everforest_better_performance = 1
vim.g.everforest_diagnostic_virtual_text = "colored"
vim.g.everforest_float_style = "blend"
vim.g.everforest_pmenu_style = "blend"
vim.g.everforest_transparent_background = 1

vim.cmd([[colorscheme everforest]])
