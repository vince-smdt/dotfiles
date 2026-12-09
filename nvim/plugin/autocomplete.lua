local function setup()
	vim.pack.add({
		{ src = GH .. "saghen/blink.lib" },
		{ src = GH .. "saghen/blink.cmp" },
		{ src = GH .. "folke/lazydev.nvim" },
	})

	require("lazydev").setup({
		library = {
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
		},
	})

	require("blink.cmp").setup({
		keymap = { preset = "default" },
		completion = {
			documentation = { auto_show = false, auto_show_delay_ms = 500 },
		},
		sources = {
			default = { "lsp", "path", "snippets", "lazydev" },
			providers = {
				lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
			},
		},
		fuzzy = { implementation = "lua" },
		signature = { enabled = true },
	})
end

vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = setup })
