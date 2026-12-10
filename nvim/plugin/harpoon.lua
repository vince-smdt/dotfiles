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

vim.keymap.set("n", "<leader>h", function()
	hp().ui:toggle_quick_menu(hp():list())
end, { desc = "Harpoon menu" })

vim.keymap.set("n", "<leader>a", function()
	hp():list():add()
end, { desc = "Harpoon add file" })

vim.keymap.set("n", "<leader>0", function()
  harpoon:list():select(1)
end)
vim.keymap.set("n", "<leader>1", function()
  harpoon:list():select(2)
end)
vim.keymap.set("n", "<leader>2", function()
  harpoon:list():select(3)
end)
vim.keymap.set("n", "<leader>3", function()
  harpoon:list():select(4)
end)
vim.keymap.set("n", "<leader>4", function()
  harpoon:list():select(5)
end)
vim.keymap.set("n", "<leader>5", function()
  harpoon:list():select(6)
end)
vim.keymap.set("n", "<leader>6", function()
  harpoon:list():select(7)
end)
vim.keymap.set("n", "<leader>7", function()
  harpoon:list():select(8)
end)
vim.keymap.set("n", "<leader>8", function()
  harpoon:list():select(9)
end)
vim.keymap.set("n", "<leader>9", function()
  harpoon:list():select(10)
end)
