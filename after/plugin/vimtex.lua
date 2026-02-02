
-- Vimtex configuration
-- Viewer: Skim (macOS)
vim.g.vimtex_view_method = 'skim'

-- Sync from Vim to Skim (Forward Search)
vim.g.vimtex_view_skim_sync = 1

-- Focus Skim after compilation? (1 = yes, 0 = no)
vim.g.vimtex_view_skim_activate = 1

-- Compiler: Default is latexmk
-- Ensure you have latexmk installed: `brew install latexmk`
-- And a TeX distribution: `brew install --cask basictex`
vim.g.vimtex_compiler_method = 'latexmk'
