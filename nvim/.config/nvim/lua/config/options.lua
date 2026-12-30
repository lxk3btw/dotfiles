-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.relativenumber = false
vim.g.autoformat = false
vim.opt.wrap = true -- it makes the lines wrap around the screen instead of going off the screen

-- 4-space indentation everywhere, using spaces instead of tabs
vim.opt.expandtab = true -- insert spaces when pressing Tab
vim.opt.tabstop = 4 -- a real tab character counts as 4 columns
vim.opt.shiftwidth = 4 -- size of an indent (>>, <<, auto-indent)
vim.opt.softtabstop = 4 -- Tab/Backspace in insert mode moves 4 columns
