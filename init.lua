vim.g.lspconfig_deprecation_warnings = true 

-- Set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "
local py = vim.fn.exepath("python3")
vim.g.python3_host_prog = (py ~= "" and py) or "/usr/bin/python3"

-- Full path to diff on macOS
vim.g.undotree_DiffCmd = "/usr/bin/diff"

-- Easier window navigation
--
vim.keymap.set("n", "<leader>'", "<C-w>w", { silent = true })
vim.keymap.set("i", "kj", "<Esc>")

--visual block mode
vim.keymap.set('n', '<C-b>', '<C-q>', { noremap = true, silent = true }) -- Remap Ctrl+i to visual block mode

-- Command mode: 'kj' to Escape
vim.keymap.set("c", "kj", "<Esc>")

-- Visual mode: <Tab> to Escape
vim.keymap.set("v", "<Tab>", "<Esc>")

-- System copy paste
vim.keymap.set("n", '<leader>y', '"+y"')
vim.keymap.set("n", '<leader>pp', '"+p"')
vim.keymap.set("v", '<leader>y', '"+y"')
vim.keymap.set("v", '<leader>pp', '"+p"')

-- Disable Esc in insert and command mode
vim.keymap.set("i", "<Esc>", "<nop>")
vim.keymap.set("c", "<Esc>", "<nop>")



-- General options
vim.opt.relativenumber = true    -- set rnu
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true 
vim.opt.incsearch = true       -- set incsearch
vim.opt.hlsearch = true       -- set incsearch
vim.opt.termguicolors  = true
vim.opt.scrolloff = 6
vim.opt.updatetime = 50

vim.opt.number = true            -- set number
vim.opt.smartindent = true       -- set smartindent
vim.opt.syntax = "on"            -- syntax highlighting
vim.opt.wrap = true            -- syntax highlighting

-- Cursor line and numbering highlight
vim.opt.cursorline = true
vim.opt.cursorlineopt = "both" 

-- Configure texpresso path
local texpresso_path = "/Users/loaner/.config/nvim/texpresso/build/texpresso"
vim.g.texpresso_path = texpresso_path


pcall(require, "nobce.packer")

