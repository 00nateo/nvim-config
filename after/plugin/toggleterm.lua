require("toggleterm").setup({
  size = 10,
  open_mapping = [[<c-\>]], -- default mapping
  direction = "horizontal",      -- can be "vertical" | "horizontal" | "float" | "tab"
  shade_terminals = true,
  shell = "bash.exe", -- change the default shell
  
})

-- Normal mode keymaps
vim.keymap.set("n", "<leader>pt", "<cmd>ToggleTerm<cr>", { noremap = true, silent = true })

-- Terminal mode keymaps
function _G.set_terminal_keymaps()
  local opts = { buffer = 0 }
  vim.keymap.set('t', 'kj', [[<C-\><C-n>]], opts)  -- escape terminal
end

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*",
  callback = function() set_terminal_keymaps() end,
  
})

