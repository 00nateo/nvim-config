# Neovim macOS Setup - Quick Reference

## 🚀 Quick Start

```bash
# Test your config
nvim

# Run the automated fix script (if needed)
bash ~/.config/nvim/fix_nvim_macos.sh

# Update plugins
nvim -c 'PackerUpdate'
```

## 📋 What Was Fixed

| Component | Windows Path | macOS Path |
|-----------|--------------|------------|
| Python | `C:/Users/nobce/AppData/.../python.exe` | `/usr/bin/python3` |
| Diff | `C:\\Program Files\\Git\\...\\diff.exe` | `/usr/bin/diff` |
| Terminal | `bash.exe` | `vim.o.shell` (auto) |
| GHCi | `C:\\...\\ghci.exe` | Auto-detect or `ghci` |

## 🔑 Essential Keybindings

### Navigation
```
Space          - Leader key
kj (insert)    - Escape
Tab (visual)   - Escape

<leader>pf     - Find files (Telescope)
<C-p>          - Git files
<leader>-      - File tree (Neo-tree)
-              - Oil file explorer

<leader>a      - Harpoon: Add file
<C-e>          - Harpoon: Quick menu
!, @, #, $     - Harpoon: Jump to file 1-4
```

### Buffers & Windows
```
Tab / S-Tab    - Next/Previous buffer
<leader>1-9    - Go to buffer 1-9
<leader>x      - Close buffer

<C-h/j/k/l>    - Navigate splits
<leader>sv/sh  - Split vert/horiz
```

### LSP & Code
```
K              - Hover docs
gd             - Go to definition
gr             - References
<F2>           - Rename
<F3>           - Format
<F4>           - Code action
```

### AI Tools
```
<leader>cc     - CodeCompanion actions
<leader>=      - Toggle AI chat
ga (visual)    - Add to AI chat
```

## 📦 Installed Plugins (29+)

✅ **File Navigation:** Telescope, Neo-tree, Oil, Harpoon, Undotree  
✅ **Code Intelligence:** Treesitter, LSP, Mason  
✅ **Completion:** nvim-cmp, LuaSnip, Copilot  
✅ **UI:** Gruvbox, Lualine, Bufferline  
✅ **Tools:** ToggleTerm, CodeCompanion  

## 🔧 Common Commands

```vim
:PackerStatus      - Check plugin status
:PackerSync        - Install/update all plugins
:PackerClean       - Remove unused plugins

:Mason             - Manage LSP servers
:checkhealth       - System diagnostics
```

## 📚 Documentation Files

- `MIGRATION_GUIDE.md` - Full migration details
- `CHANGELOG.md` - Detailed change log
- `fix_nvim_macos.sh` - Automation script

## 🐛 Troubleshooting

**Plugins not loading?**
```bash
nvim --headless -c 'PackerSync' -c 'qa'
```

**LSP not working?**
```vim
:Mason  # Install servers manually
```

**Colors not showing?**
```vim
:PackerSync  # Reinstall gruvbox-material
```

## ✅ Verification

```bash
# Test startup
nvim --headless -c 'lua print("OK")' -c 'qa'

# Count plugins
ls ~/.local/share/nvim/site/pack/packer/start/ | wc -l
# Should show: 29+
```

## 🎯 Next Steps

1. Open Neovim: `nvim`
2. Install LSP servers: `:Mason`
3. Select languages you need
4. Press `i` to install
5. Restart Neovim

---

**All systems ready! Happy coding! 🎉**
