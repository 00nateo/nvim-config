vim.g.lspconfig_deprecation_warnings = 0 
vim.g.lspconfig_deprecation_warnings = false
-- Set leader key (optional)
--
vim.g.mapleader = " "
vim.g.python3_host_prog = "C:/Users/nobce/AppData/Local/Programs/Python/Python312/python.exe"

-- Full path to diff.exe inside Git
vim.g.undotree_DiffCmd = "C:\\Program Files\\Git\\usr\\bin\\diff.exe"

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
vim.opt.scrolloff = 8
vim.opt.updatetime = 50

vim.opt.number = true            -- set number
vim.opt.smartindent = true       -- set smartindent
vim.opt.syntax = "on"            -- syntax highlighting


