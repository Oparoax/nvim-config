-- Basic settings
vim.o.tabstop = 4 -- Number of spaces a tab represents
vim.o.shiftwidth = 4 -- Number of spaces for each indentation
vim.o.expandtab = true -- Convert tabs to spaces
vim.o.smartindent = true -- Automatically indent new lines
vim.o.cursorline = true -- Highlight the current line
vim.o.termguicolors = true -- Enable 24-bit RGB colors

vim.cmd('filetype plugin indent on')
vim.cmd('language en_GB.utf8')
vim.opt.spelllang = 'en_gb'

-- line numbers are handy
vim.opt.number = true
-- But not in the terminal
vim.api.nvim_create_autocmd({ 'TermOpen' }, { command = "setlocal nonumber" })

-- I want to be able to read long lines nicely
vim.wo.wrap = true
vim.wo.linebreak = true
vim.wo.list = false

-- Syntax highlighting and filetype plugins
vim.cmd('syntax enable')
vim.cmd('filetype plugin indent on')

-- Leader key
vim.g.mapleader = ' ' -- Space as the leader key
vim.api.nvim_set_keymap('n', '<Leader>w', ':w<CR>', { noremap = true, silent = true })

-- Initialize core settings first
require('user.options')
require('user.keymaps')

-- Load plugin manager
require('user.plugins')

-- Set up plugins with dependencies
require('user.treesitter') -- Set up before LSP for better highlighting
require('user.lsp')  -- Depends on language servers being available
require('user.completion') -- Depends on LSP configuration
require('user.telescope') -- Often integrates with LSP
require('user.lazygit')
require('user.neo-tree')
-- Configure UI components last
require('user.theme')
require('user.gitsigns')
require('user.statusline')

-- Set yank onto clipboard
vim.opt.clipboard = "unnamedplus"
