local function setup()
	vim.pack.add({
		{ src = GH .. "folke/which-key.nvim" },
	})

	require("which-key").setup({
		preset = "helix",
		delay = 1000,
		win = { title_pos = "center" },
		keys = { scroll_down = "<c-f>", scroll_up = "<c-b>" },
		spec = {
			{ "<leader>", group = "Leader" },
			{ "<leader>s", group = "[S]earch" },
			{ "<leader>t", group = "[T]oggle" },
			{ "<leader>g", group = "[G]it" },
			{ "<leader>d", group = "[D]ebug" },
			{ "<leader>y", group = "[Y]ank path" },
		},
	})
end

vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = setup })
