local function setup()
	vim.pack.add({
		{ src = GH .. "folke/which-key.nvim" },
	})

	require("which-key").setup({
		delay = 0,
		spec = {
			{ "<leader>s", group = "[S]earch" },
			{ "<leader>t", group = "[T]oggle" },
			{ "<leader>g", group = "[G]it" },
			{ "<leader>d", group = "[D]ebug" },
		},
	})
end

vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = setup })
