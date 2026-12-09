local function setup()
	vim.pack.add({
		{ src = GH .. "stevearc/conform.nvim" },
	})

	require("conform").setup({
		notify_on_error = false,
		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
		formatters_by_ft = {
			c = { "clang-format" },
			cpp = { "clang-format" },
			lua = { "stylua" },
		},
	})

	vim.keymap.set("", "<leader>f", function()
		require("conform").format({ async = true, lsp_format = "fallback" })
	end, { desc = "[F]ormat buffer" })
end

vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = setup })
