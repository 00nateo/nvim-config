local status_ok, codecompanion = pcall(require, "codecompanion")
if not status_ok then
  return
end

codecompanion.setup({
  display = {
    chat = {
      window = {
        layout = "vertical",
        position = "right",
        width = 0.35,
        height = 1.0,
        full_height = true,
      },
    },
  },
})

vim.keymap.set({"n","v"}, "<leader>cc", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set({"n","v"}, "<leader>=", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })
vim.cmd([[cabbrev cc CodeCompanion]])

