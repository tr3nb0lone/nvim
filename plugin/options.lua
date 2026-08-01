local v = vim
local set = vim.opt

-- Sync clipboard
v.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

-- relative number (essential)
set.number = true
set.relativenumber = true

set.mouse = "a"
set.showmode = false
set.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
set.clipboard = "unnamedplus"
set.cursorline = true

set.smartcase = true
set.ignorecase = true

set.smartindent = true
set.termguicolors = true
set.incsearch = true

set.backup = false
set.undofile = true
set.swapfile = false
set.undolevels = 10000
set.undodir = os.getenv("HOME") .. "/.nvim/undodir"

set.signcolumn = "yes"
set.scrolloff = 8

-- cmdline
set.pumborder = "single"
set.pumheight = 7
set.pumwidth = 10

-- Lines:
v.api.nvim_set_hl(0, "CursorLineNr", { fg = "white", bg = "none" })

-- Set the colorscheme here, 'cause why not?
vim.cmd("colorscheme oxocarbon")

-- workaround for a common problem faced with nvim's terminal:
v.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { noremap = true })

-- hl-groups 4 me:
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
