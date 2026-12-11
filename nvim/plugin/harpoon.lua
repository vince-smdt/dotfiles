vim.pack.add({
	{ src = GH .. "nvim-lua/plenary.nvim" },
	{ src = GH .. "ThePrimeagen/harpoon", version = "harpoon2" },
})

local function to_filename_first(path)
	local file = vim.fn.fnamemodify(path, ":t")
	local dir = vim.fn.fnamemodify(path, ":h")
	dir = vim.fs.relpath(vim.fn.getcwd(), dir) or dir
	return dir == "." and file or file .. " " .. dir
end

local function from_filename_first(line)
	local file, dir = line:match("^(%S+) (.+)$")
	return file and dir .. "/" .. file or line
end

local harpoon
local function hp()
	if not harpoon then
		harpoon = require("harpoon")
		local default = require("harpoon.config").get_default_config().default
		harpoon:setup({
			default = {
				display = function(item)
					return to_filename_first(item.value)
				end,
				create_list_item = function(config, line)
					return default.create_list_item(config, line and from_filename_first(line))
				end,
			},
		})
	end
	return harpoon
end

vim.api.nvim_set_hl(0, "HarpoonDir", { default = true, link = "Comment" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = "harpoon",
	callback = function()
		vim.cmd([[syntax match HarpoonDir /^\S\+ \zs.*$/]])
	end,
})

vim.keymap.set("n", "<leader>h", function()
	hp().ui:toggle_quick_menu(hp():list())
end, { desc = "Harpoon menu" })

vim.keymap.set("n", "<leader>a", function()
	hp():list():add()
end, { desc = "Harpoon add file" })

vim.keymap.set("n", "<leader>1", function()
  hp():list():select(1)
end)
vim.keymap.set("n", "<leader>2", function()
  hp():list():select(2)
end)
vim.keymap.set("n", "<leader>3", function()
  hp():list():select(3)
end)
vim.keymap.set("n", "<leader>4", function()
  hp():list():select(4)
end)
vim.keymap.set("n", "<leader>5", function()
  hp():list():select(5)
end)
vim.keymap.set("n", "<leader>6", function()
  hp():list():select(6)
end)
vim.keymap.set("n", "<leader>7", function()
  hp():list():select(7)
end)
vim.keymap.set("n", "<leader>8", function()
  hp():list():select(8)
end)
vim.keymap.set("n", "<leader>9", function()
  hp():list():select(9)
end)
vim.keymap.set("n", "<leader>0", function()
  hp():list():select(10)
end)
