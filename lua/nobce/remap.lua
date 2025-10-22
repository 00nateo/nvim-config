vim.g.mapleader = " "
-- Keymaps
-- Insert mode: 'kj' to Escape
vim.keymap.set("i", "kj", "<Esc>")


-- Command mode: 'kj' to Escape
vim.keymap.set("c", "kj", "<Esc>")

-- Visual mode: <Tab> to Escape
vim.keymap.set("v", "<Tab>", "<Esc>")

-- Disable Esc in insert and command mode
vim.keymap.set("i", "<Esc>", "<nop>")
vim.keymap.set("c", "<Esc>", "<nop>")
