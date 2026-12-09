vim.pack.add({
	{ src = GH .. "nvim-treesitter/nvim-treesitter" },
})

require("nvim-treesitter").install({ "cpp", "diff", "luadoc", "python" })

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
			vim.cmd("TSUpdate")
		end
	end,
})
