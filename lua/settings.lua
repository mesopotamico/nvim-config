
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

--Use system clipboard
vim.opt.clipboard = "unnamedplus"

vim.opt.termguicolors = true

--Color scheme
vim.cmd("colorscheme gruvbox")
vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})

--fat cursor
vim.opt.guicursor = ""
--no line wrap
vim.opt.wrap = false
vim.opt.smartindent = true

--Scroll options

vim.opt.scrolloff = 8
vim.opt.updatetime = 50


