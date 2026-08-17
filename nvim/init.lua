-- requiring something just makes sure its loaded when neovim is loaded up in the terminal
require("crimson.remap")
require("crimson.lazy")
require("crimson.options")
require("plugins.render-markdown")
require("lazy").setup("crimson.lazy")
require("plugins.telescope")
print "init.lua loaded successfully"

-- sets the clip board to work with xclip
vim.opt.clipboard = "unnamedplus"
vim.opt.showmatch = true

-- for plugin comments see the perspective githubs for the plugins themselves
