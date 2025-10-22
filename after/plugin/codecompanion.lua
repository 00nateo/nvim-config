require("codecompanion").setup({
  display = {
    chat = {
      window = {
        layout = "vertical",   -- vertical split
        position = "right",    -- force it to open on the right
        width = 0.35,          -- 35% of the screen width
        height = 1.0,          -- full height
        full_height = true,
      },
    },
  },
})

vim.keymap.set({"n","v"}, "<leader>cc", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })

--vim.keymap.set({"n","v"}, "<leader>=", function() vim.cmd("CodeCompanionChat Toggle") vim.cmd("vertical resize 50") end)
vim.keymap.set({"n","v"}, "<leader>=", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })

vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })
vim.cmd([[cabbrev cc CodeCompanion]])

