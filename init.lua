vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.cmd.colorscheme = "oxocarbon"

-- Bootstrap lazy.nvim w/o a prpper err handling
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{ import = "plugins" },
		{ import = "utils" },
		{ "folke/todo-comments.nvim", opts = {} },
	},

	git = {
		timeout = 600,
		url_format = "https://github.com/%s.git",
		throttle = {
			enabled = true,
			rate = 5,
			duration = 5 * 1000, -- in ms
		},
	},
	install = { colorscheme = { "habamax" } },
	change_detection = { notify = false },
})
