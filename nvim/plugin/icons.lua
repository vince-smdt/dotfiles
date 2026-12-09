vim.pack.add({
	{ src = GH .. "nvim-mini/mini.icons" },
})

local icons = require("mini.icons")
icons.setup()
icons.mock_nvim_web_devicons()
