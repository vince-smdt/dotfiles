vim.pack.add({
	{ src = GH .. "nvim-lua/plenary.nvim" },
	{ src = GH .. "ThePrimeagen/harpoon", version = "harpoon2" },
})
local harpoon
local function hp()
	if not harpoon then
		harpoon = require("harpoon")
		harpoon:setup()
	end
	return harpoon
end

vim.keymap.set("n", "<leader>a", function()
	hp():list():add()
end, { desc = "Harpoon add file" })

vim.keymap.set("n", "<C-e>", function()
	hp().ui:toggle_quick_menu(hp():list())
end, { desc = "Harpoon menu" })

vim.keymap.set("n", "<C-h>", function()
	hp():list():select(1)
end, { desc = "Harpoon file 1" })

vim.keymap.set("n", "<C-j>", function()
	hp():list():select(2)
end, { desc = "Harpoon file 2" })

vim.keymap.set("n", "<C-k>", function()
	hp():list():select(3)
end, { desc = "Harpoon file 3" })

vim.keymap.set("n", "<C-l>", function()
	hp():list():select(4)
end, { desc = "Harpoon file 4" })

vim.keymap.set("n", "<C-p>", function()
	hp():list():prev()
end, { desc = "Harpoon previous" })

vim.keymap.set("n", "<C-n>", function()
	hp():list():next()
end, { desc = "Harpoon next" })
