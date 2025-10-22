-- Buffer navigation with Tab
vim.keymap.set('n', '<Tab>', ':BufferLineCycleNext<CR>', { silent = true, desc = 'Next buffer' })
vim.keymap.set('n', '<S-Tab>', ':BufferLineCyclePrev<CR>', { silent = true, desc = 'Previous buffer' })

-- Jump to specific buffer by number
vim.keymap.set('n', '<leader>1', '<Cmd>BufferLineGoToBuffer 1<CR>', { silent = true, desc = 'Go to buffer 1' })
vim.keymap.set('n', '<leader>2', '<Cmd>BufferLineGoToBuffer 2<CR>', { silent = true, desc = 'Go to buffer 2' })
vim.keymap.set('n', '<leader>3', '<Cmd>BufferLineGoToBuffer 3<CR>', { silent = true, desc = 'Go to buffer 3' })
vim.keymap.set('n', '<leader>4', '<Cmd>BufferLineGoToBuffer 4<CR>', { silent = true, desc = 'Go to buffer 4' })
vim.keymap.set('n', '<leader>5', '<Cmd>BufferLineGoToBuffer 5<CR>', { silent = true, desc = 'Go to buffer 5' })
vim.keymap.set('n', '<leader>6', '<Cmd>BufferLineGoToBuffer 6<CR>', { silent = true, desc = 'Go to buffer 6' })
vim.keymap.set('n', '<leader>7', '<Cmd>BufferLineGoToBuffer 7<CR>', { silent = true, desc = 'Go to buffer 7' })
vim.keymap.set('n', '<leader>8', '<Cmd>BufferLineGoToBuffer 8<CR>', { silent = true, desc = 'Go to buffer 8' })
vim.keymap.set('n', '<leader>9', '<Cmd>BufferLineGoToBuffer 9<CR>', { silent = true, desc = 'Go to buffer 9' })

-- Close buffers
vim.keymap.set('n', '<leader>x', ':bdelete<CR>', { silent = true, desc = 'Close current buffer' })
vim.keymap.set('n', '<leader>X', ':bdelete!<CR>', { silent = true, desc = 'Force close buffer' })
vim.keymap.set('n', '<leader>bc', ':BufferLinePickClose<CR>', { silent = true, desc = 'Pick buffer to close' })

-- Pin/unpin buffer
vim.keymap.set('n', '<leader>bp', ':BufferLineTogglePin<CR>', { silent = true, desc = 'Toggle pin buffer' })

-- Sort buffers
vim.keymap.set('n', '<leader>bs', ':BufferLineSortByDirectory<CR>', { silent = true, desc = 'Sort by directory' })
vim.keymap.set('n', '<leader>be', ':BufferLineSortByExtension<CR>', { silent = true, desc = 'Sort by extension' })

-- ===== SPLIT/WINDOW MANAGEMENT =====
-- Navigate between splits
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left split' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to below split' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to above split' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right split' })

-- Create splits
vim.keymap.set('n', '<leader>sv', '<C-w>v', { desc = 'Split vertically' })
vim.keymap.set('n', '<leader>sh', '<C-w>s', { desc = 'Split horizontally' })
vim.keymap.set('n', '<leader>se', '<C-w>=', { desc = 'Make splits equal size' })
vim.keymap.set('n', '<leader>sx', ':close<CR>', { desc = 'Close current split' })

-- Resize splits
vim.keymap.set('n', '<C-Up>', ':resize +2<CR>', { silent = true, desc = 'Increase height' })
vim.keymap.set('n', '<C-Down>', ':resize -2<CR>', { silent = true, desc = 'Decrease height' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { silent = true, desc = 'Decrease width' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { silent = true, desc = 'Decrease width' })
