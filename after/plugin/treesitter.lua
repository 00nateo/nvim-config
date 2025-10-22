require("nvim-treesitter.configs").setup {
  -- Install all maintained parsers
  ensure_installed = {"lua", "java", "python", "cpp", "javascript", "dart", "html", "typescript", "json", "css"}, 
  sync_install = false,
  auto_install = true,

  ignore_install = { "tsx" }, 

  highlight = {
    enable = true,              -- enable Tree-sitter highlighting
    additional_vim_regex_highlighting = false, -- turn off old regex highlight
  },
}

