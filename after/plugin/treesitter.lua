local status_ok, configs = pcall(require, "nvim-treesitter.configs")
if not status_ok then
  return
end

configs.setup {
  ensure_installed = {"lua", "java", "python", "cpp", "javascript", "dart", "html", "typescript", "json", "css"},
  sync_install = false,
  auto_install = true,

  ignore_install = { "tsx" },

  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },
}

