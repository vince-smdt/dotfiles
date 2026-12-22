vim.pack.add({
	{ src = GH .. "sainnhe/everforest" },
})

vim.g.everforest_background = "hard"
vim.g.everforest_better_performance = 1
vim.g.everforest_diagnostic_virtual_text = "colored"
vim.g.everforest_float_style = "blend"
vim.g.everforest_pmenu_style = "blend"
vim.g.everforest_transparent_background = 2

vim.cmd([[colorscheme everforest]])
