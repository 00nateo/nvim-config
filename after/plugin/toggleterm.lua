local status_ok, toggleterm = pcall(require, "toggleterm")
if not status_ok then
  return
end

toggleterm.setup({
  size = 10,
  open_mapping = [[<c-\>]],
  direction = "horizontal",
  shade_terminals = true,
  shell = vim.o.shell, -- Use the default shell (zsh/bash on macOS)
})

-- Normal mode keymaps
vim.keymap.set("n", "<leader>pt", "<cmd>ToggleTerm<cr>", { noremap = true, silent = true })

-- Terminal mode keymaps
function _G.set_terminal_keymaps()
  local opts = { buffer = 0 }
  vim.keymap.set('t', 'kj', [[<C-\><C-n>]], opts)
end

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*",
  callback = function() set_terminal_keymaps() end,
})

