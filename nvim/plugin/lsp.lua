local function setup()
	vim.pack.add({
		{ src = GH .. "neovim/nvim-lspconfig" },
		{ src = GH .. "mason-org/mason.nvim" },
	})

	require("mason").setup()

	vim.api.nvim_create_autocmd("LspAttach", {
		group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
		callback = function(event)
			local map = function(keys, func, desc, mode)
				mode = mode or "n"
				vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
			end

			map("ga", vim.lsp.buf.code_action, "Code Action", { "n", "x" })
			map("gd", require("telescope.builtin").lsp_definitions, "Definition")
			map("gD", vim.lsp.buf.declaration, "Declaration")
			map("gR", require("telescope.builtin").lsp_references, "References")
			map("gI", require("telescope.builtin").lsp_implementations, "Implementation")
			map("gy", require("telescope.builtin").lsp_type_definitions, "Type Definition")
			map("gO", require("telescope.builtin").lsp_document_symbols, "Document Symbols")
			map("gW", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Workspace Symbols")
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
			end, "Toggle Inlay Hints")

			local client = vim.lsp.get_client_by_id(event.data.client_id)
			if client and client.name == "clangd" then
				map("gs", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch Source/Header")
			end
		end,
	})

	vim.diagnostic.config({
		severity_sort = true,
		float = { source = "if_many" },
		underline = { severity = vim.diagnostic.severity.ERROR },
		signs = {
			text = {
				[vim.diagnostic.severity.ERROR] = "󰅚 ",
				[vim.diagnostic.severity.WARN] = "󰀪 ",
				[vim.diagnostic.severity.INFO] = "󰋽 ",
				[vim.diagnostic.severity.HINT] = "󰌶 ",
			},
		},
		virtual_text = { source = "if_many", spacing = 2 },
	})

	vim.lsp.config("lua_ls", {
		settings = {
			Lua = {
				completion = {
					callSnippet = "Replace",
				},
			},
		},
	})

	vim.lsp.enable({ "clangd", "basedpyright", "lua_ls" })
end

vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = setup })
