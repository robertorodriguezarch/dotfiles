-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.o.wrap = true
vim.o.cursorline = false
vim.g.snacks_animate = false
--
-- Hard-disable indent guides
vim.g.indent_blankline_enabled = false
vim.g.miniindentscope_disable = true
vim.g.mini_indentscope_disable = true

-- Turn off Neovim's internal indentline (rare)
vim.cmd("highlight! link IndentBlanklineChar NONE")
vim.cmd("highlight! link IblIndent NONE")
vim.cmd("highlight! link MiniIndentscopeSymbol NONE")

-- Remove any conceal-style display
vim.opt.conceallevel = 0
vim.opt.list = false
vim.opt.listchars:remove("leadmultispace")
vim.opt.listchars:remove("space")

-- Remove skinny line in insert mode
-- vim.opt.guicursor = ""

vim.opt.scrolloff = 12
vim.opt.sidescrolloff = 12

vim.opt.scroll = 8

-- Makes _ stop counting as part of a word globally
vim.opt.iskeyword:remove("_")
