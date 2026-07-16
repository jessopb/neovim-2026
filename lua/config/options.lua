local opt = vim.opt

vim.o.termguicolors = true
vim.g.autoformat = true

opt.number = true
opt.relativenumber = false
opt.mouse = "a"
opt.showmode = false

-- Scheduled because clipboard detection can slow startup slightly.
vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)

opt.breakindent = true
opt.autoindent = true
opt.smartindent = true

opt.undofile = true
opt.swapfile = false
opt.backup = false

opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true
opt.inccommand = "split"

opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 10
opt.sidescrolloff = 8

opt.updatetime = 250
opt.timeoutlen = 500

opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "cursor"

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2

opt.wrap = false
opt.backspace = { "start", "eol", "indent" }

opt.list = true
opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
}

opt.wildignore:append({ "*/node_modules/*" })
opt.completeopt = { "menu", "menuone", "noselect" }

-- Continue comments when pressing Enter in a comment.
opt.formatoptions:append({ "r" })
