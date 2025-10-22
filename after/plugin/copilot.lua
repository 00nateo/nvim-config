local ok_suggestion, suggestion = pcall(require, 'copilot.suggestion')
if not ok_suggestion then
  return
end

vim.keymap.set('i', '<C-]>', function()
  suggestion.toggle_auto_trigger()
end, { desc = 'Copilot toggle inline suggestions' })








