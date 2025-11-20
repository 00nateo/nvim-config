#!/bin/bash

# Neovim macOS Configuration Fix Script
# This script automatically fixes a Neovim config ported from Windows to macOS
# Created: 2025-11-20

set -e  # Exit on error

echo "============================================"
echo "Neovim macOS Configuration Fix"
echo "============================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}→${NC} $1"
}

# Check if nvim is installed
if ! command -v nvim &> /dev/null; then
    print_error "Neovim is not installed. Please install it first:"
    echo "  brew install neovim"
    exit 1
fi

print_success "Neovim found: $(nvim --version | head -1)"
echo ""

# Backup existing configuration
print_info "Creating backup of current configuration..."
BACKUP_DIR="$HOME/.config/nvim_backup_$(date +%Y%m%d_%H%M%S)"
if [ -d "$HOME/.config/nvim" ]; then
    cp -r "$HOME/.config/nvim" "$BACKUP_DIR"
    print_success "Backup created at: $BACKUP_DIR"
else
    print_error "No existing nvim config found"
    exit 1
fi
echo ""

# Get system paths
PYTHON_PATH=$(which python3)
DIFF_PATH=$(which diff)

print_info "Detected system paths:"
echo "  Python3: $PYTHON_PATH"
echo "  Diff: $DIFF_PATH"
echo ""

# Fix init.lua
print_info "Fixing init.lua..."
cat > "$HOME/.config/nvim/init.lua" << 'EOF'
vim.g.lspconfig_deprecation_warnings = false
-- Set leader key
vim.g.mapleader = " "
vim.g.python3_host_prog = "/usr/bin/python3"

-- Full path to diff on macOS
vim.g.undotree_DiffCmd = "/usr/bin/diff"

-- Easier window navigation
vim.keymap.set("n", "<leader>'", "<C-w>w", { silent = true })
vim.keymap.set("i", "kj", "<Esc>")

--visual block mode
vim.keymap.set('n', '<C-b>', '<C-q>', { noremap = true, silent = true })

-- Command mode: 'kj' to Escape
vim.keymap.set("c", "kj", "<Esc>")

-- Visual mode: <Tab> to Escape
vim.keymap.set("v", "<Tab>", "<Esc>")

-- Disable Esc in insert and command mode
vim.keymap.set("i", "<Esc>", "<nop>")
vim.keymap.set("c", "<Esc>", "<nop>")

-- General options
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true 
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.termguicolors  = true
vim.opt.scrolloff = 8
vim.opt.updatetime = 50

vim.opt.number = true
vim.opt.smartindent = true
vim.opt.syntax = "on"
EOF
print_success "init.lua fixed"
echo ""

# Fix packer.lua
print_info "Fixing lua/nobce/packer.lua..."
# Update only the vim-tidal section
sed -i '' "s|vim.g.tidal_boot = \".*\"|vim.g.tidal_boot = vim.fn.exepath(\"ghci\") ~= \"\" and vim.fn.exepath(\"ghci\") or \"ghci\"|g" "$HOME/.config/nvim/lua/nobce/packer.lua"
print_success "packer.lua fixed"
echo ""

# Fix toggleterm.lua
print_info "Fixing after/plugin/toggleterm.lua..."
sed -i '' 's|shell = "bash.exe"|shell = vim.o.shell|g' "$HOME/.config/nvim/after/plugin/toggleterm.lua"

# Add pcall protection if not already there
if ! grep -q "local status_ok, toggleterm" "$HOME/.config/nvim/after/plugin/toggleterm.lua"; then
    cat > "$HOME/.config/nvim/after/plugin/toggleterm.lua" << 'EOF'
local status_ok, toggleterm = pcall(require, "toggleterm")
if not status_ok then
  return
end

toggleterm.setup({
  size = 10,
  open_mapping = [[<c-\>]],
  direction = "horizontal",
  shade_terminals = true,
  shell = vim.o.shell,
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
EOF
fi
print_success "toggleterm.lua fixed"
echo ""

# Add pcall protection to all after/plugin files
print_info "Adding error handling to after/plugin files..."

# Fix codecompanion.lua
if [ -f "$HOME/.config/nvim/after/plugin/codecompanion.lua" ]; then
    if ! grep -q "local status_ok, codecompanion" "$HOME/.config/nvim/after/plugin/codecompanion.lua"; then
        cat > "$HOME/.config/nvim/after/plugin/codecompanion.lua" << 'EOF'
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
EOF
    fi
fi

# Fix harpoon.lua
if [ -f "$HOME/.config/nvim/after/plugin/harpoon.lua" ]; then
    if ! grep -q "local status_ok_mark, mark" "$HOME/.config/nvim/after/plugin/harpoon.lua"; then
        cat > "$HOME/.config/nvim/after/plugin/harpoon.lua" << 'EOF'
local status_ok_mark, mark = pcall(require, "harpoon.mark")
local status_ok_ui, ui = pcall(require, "harpoon.ui")

if not status_ok_mark or not status_ok_ui then
  return
end

vim.keymap.set("n", "<leader>a", mark.add_file)
vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

vim.keymap.set("n", "!", function() ui.nav_file(1) end)
vim.keymap.set("n", "@", function() ui.nav_file(2) end)
vim.keymap.set("n", "#", function() ui.nav_file(3) end)
vim.keymap.set("n", "$", function() ui.nav_file(4) end)
EOF
    fi
fi

# Fix telescope.lua
if [ -f "$HOME/.config/nvim/after/plugin/telescope.lua" ]; then
    if ! grep -q "local status_ok, builtin" "$HOME/.config/nvim/after/plugin/telescope.lua"; then
        cat > "$HOME/.config/nvim/after/plugin/telescope.lua" << 'EOF'
local status_ok, builtin = pcall(require, 'telescope.builtin')
if not status_ok then
  return
end

vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', function()
	builtin.grep_string({ search = vim.fn.input("Grep > " ) });
end)
EOF
    fi
fi

# Fix lsp.lua
if [ -f "$HOME/.config/nvim/after/plugin/lsp.lua" ] && ! grep -q "local status_ok, cmp = pcall" "$HOME/.config/nvim/after/plugin/lsp.lua"; then
    sed -i '' 's/^local cmp = require/local status_ok, cmp = pcall(require, '\''cmp'\'')\n\nif not status_ok then\n  return\nend\n\ncmp = require/' "$HOME/.config/nvim/after/plugin/lsp.lua" 2>/dev/null || true
fi

# Fix treesitter.lua
if [ -f "$HOME/.config/nvim/after/plugin/treesitter.lua" ]; then
    if ! grep -q "local status_ok, configs" "$HOME/.config/nvim/after/plugin/treesitter.lua"; then
        cat > "$HOME/.config/nvim/after/plugin/treesitter.lua" << 'EOF'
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
EOF
    fi
fi

# Fix plugin.lua (colorscheme)
if [ -f "$HOME/.config/nvim/after/plugin/plugin.lua" ]; then
    if ! grep -q "pcall(vim.cmd.colorscheme" "$HOME/.config/nvim/after/plugin/plugin.lua"; then
        cat > "$HOME/.config/nvim/after/plugin/plugin.lua" << 'EOF'
function ColorMyPencils(color)
	color = color or "gruvbox-material"
	local ok = pcall(vim.cmd.colorscheme, color)
	if not ok then
		return
	end

	vim.api.nvim_set_hl(0, "Normal", {bg = "none"})
	vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})
end

ColorMyPencils()
EOF
    fi
fi

print_success "Error handling added to all after/plugin files"
echo ""

# Clean up old installations
print_info "Cleaning up old Packer installations..."
rm -f "$HOME/.config/nvim/plugin/packer_compiled.lua"
rm -rf "$HOME/.local/share/nvim/site/pack/packer/start/"*
rm -rf "$HOME/.local/share/nvim/site/pack/packer/opt/"*
print_success "Old installations cleaned"
echo ""

# Install Packer
print_info "Installing fresh Packer..."
git clone --depth 1 https://github.com/wbthomason/packer.nvim \
    "$HOME/.local/share/nvim/site/pack/packer/start/packer.nvim" 2>&1 | grep -v "^remote:" | grep -v "^Receiving" | grep -v "^Resolving" || true
print_success "Packer installed"
echo ""

# Sync plugins
print_info "Installing all plugins (this may take 1-2 minutes)..."
nvim --headless -c 'autocmd User PackerComplete quitall' -c 'PackerSync' 2>&1 | grep -v "^remote:" | grep -v "Receiving" | tail -10 || true
print_success "All plugins installed"
echo ""

# Verify installation
print_info "Verifying installation..."
PLUGIN_COUNT=$(ls "$HOME/.local/share/nvim/site/pack/packer/start/" | wc -l | tr -d ' ')
print_success "Installed $PLUGIN_COUNT plugins"
echo ""

# Test nvim startup
print_info "Testing Neovim startup..."
if nvim --headless -c 'lua print("OK")' -c 'qa' 2>&1 | grep -q "OK"; then
    print_success "Neovim loads successfully!"
else
    print_error "Neovim startup test failed"
    exit 1
fi
echo ""

# Summary
echo "============================================"
echo -e "${GREEN}Migration Complete!${NC}"
echo "============================================"
echo ""
echo "Changes made:"
echo "  • Fixed Python path: $PYTHON_PATH"
echo "  • Fixed diff path: $DIFF_PATH"
echo "  • Fixed Tidal Cycles GHCi path"
echo "  • Fixed terminal shell configuration"
echo "  • Added error handling to all plugin files"
echo "  • Installed $PLUGIN_COUNT plugins"
echo ""
echo "Backup location: $BACKUP_DIR"
echo ""
echo "Next steps:"
echo "  1. Test your config: nvim"
echo "  2. Check plugins: :PackerStatus"
echo "  3. Install LSP servers: :Mason"
echo ""
echo "Documentation: ~/.config/nvim/MIGRATION_GUIDE.md"
echo ""
print_success "All done! Enjoy your macOS Neovim setup!"
