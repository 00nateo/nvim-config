vim.opt.signcolumn = 'yes'

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '󰅚 ',
      [vim.diagnostic.severity.WARN] = '󰀌 ',
      [vim.diagnostic.severity.INFO] = '󰋽 ',
      [vim.diagnostic.severity.HINT] = '󰌵 ',
    }
  }
})
-- vim.diagnostic.config({virtual_text=true})
-- vim.diagnostic.config({virtual_lines=true})
-- vim.diagnostic.config({
--     virtual_text = {
--         severity = {
--             vim.diagnostic.severity.ERROR,
--             vim.diagnostic.severity.INFO,
--             vim.diagnostic.severity.HINT,
--
--         }
--     }
-- })
--
--
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local opts = { buffer = event.buf }
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'go', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'gs', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, opts)
    vim.keymap.set({ 'n', 'x' }, '<F3>', function()
      vim.lsp.buf.format({ async = true })
    end, opts)
    vim.keymap.set('n', '<F4>', vim.lsp.buf.code_action, opts)
  end,
})

local has_luasnip, luasnip = pcall(require, 'luasnip')
local status_ok, cmp = pcall(require, 'cmp')

if not status_ok then
  return
end

cmp.setup({
  sources = {
    { name = 'nvim_lsp' },
  },
  snippet = {
    expand = function(args)
      if has_luasnip then
        luasnip.lsp_expand(args.body)
      elseif vim.snippet and vim.snippet.expand then
        vim.snippet.expand(args.body)
      end
    end,
  },
  mapping = cmp.mapping.preset.insert({}),
})
