-- This file can be loaded by calling `lua require('plugins')` from your init.vim
-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]
return require('packer').startup(function(use)
    -- Packer can manage itself
    use ('wbthomason/packer.nvim')
    use("nvim-lua/plenary.nvim")
    use("MunifTanjim/nui.nvim")
    use("nvim-tree/nvim-web-devicons")
    
    use {
        'nvim-telescope/telescope.nvim', tag = '0.1.8',
        requires = { {'nvim-lua/plenary.nvim'} }
    }
    use({
        'sainnhe/gruvbox-material',
        config = function()
            vim.cmd('colorscheme gruvbox-material')
            vim.g.gruvbox_material_background = 'soft'
            vim.g.gruvbox_material_foreground = 'material'
            vim.o.termguicolors = true
            vim.o.background = 'dark'
            -- Enable transparency for all windows, including Neo-tree
            --vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
            --vim.api.nvim_set_hl(0, 'NormalNC', { bg = 'none' })
            --vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
            --vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none' })
            --vim.api.nvim_set_hl(0, 'NeoTreeNormalNC', { bg = 'none' })
            --vim.api.nvim_set_hl(0, 'EndOfBuffer', { bg = 'none' })
        end
    })
    use('theprimeagen/harpoon')
    use('mbbill/undotree')
    use {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        requires = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        }
    }
    
    use {
        "stevearc/oil.nvim",
        config = function()
            require("oil").setup()
        end
    }
    use{
        'nvim-treesitter/nvim-treesitter',
        run = function()
            local ts_update = require('nvim-treesitter.install').update({ with_sync = true })
            require("nvim-treesitter.install").prefer_git = false
            ts_update()
        end,
    }
    
    -- Mason for managing LSPs (ONLY LOAD ONCE)
    use "williamboman/mason.nvim"
    use "williamboman/mason-lspconfig.nvim"
    
    -- Copilot 
    use({
        "zbirenbaum/copilot.lua",
        event = "InsertEnter",
        config = function()
            require("copilot").setup({
                panel = {
                    enabled = false,
                },
                suggestion = {
                    auto_trigger = false,
                    trigger_on_accept = false,
                    keymap = {
                        accept = "<Tab>",
                        accept_word = false,
                        accept_line = false,
                        next = false,
                        prev = false,
                        dismiss = false,
                    },
                },
            })
        end,
    })
    
    -- Completion plugins
    use 'hrsh7th/nvim-cmp'
    use 'hrsh7th/cmp-buffer'
    use 'hrsh7th/cmp-path'
    use 'hrsh7th/cmp-nvim-lsp'
    use 'hrsh7th/cmp-nvim-lua'
    use 'neovim/nvim-lspconfig'
    use 'saadparwaiz1/cmp_luasnip'
    
    -- Snippets
    use 'L3MON4D3/LuaSnip'
    use 'rafamadriz/friendly-snippets'
    
    use 'HakonHarnes/img-clip.nvim'
    use 'stevearc/dressing.nvim'
    use 'folke/snacks.nvim'
    use({
        "olimorris/codecompanion.nvim",
        requires = {
            "nvim-lua/plenary.nvim",
        }
    })
    use {"akinsho/toggleterm.nvim", tag = '*', config = function()
        require("toggleterm").setup()
    end}

    use{
        'nvim-lualine/lualine.nvim',
        requires = { 'nvim-tree/nvim-web-devicons', opt = true }
    }
    use{
        'akinsho/bufferline.nvim', tag = "*",
        requires = 'nvim-tree/nvim-web-devicons'
    }
    use {
        'tidalcycles/vim-tidal',
        ft = { 'tidal' },
        config = function()
            vim.g.tidal_target = "127.0.0.1:6010"
            -- macOS: Use system ghci if available, or customize path
            vim.g.tidal_boot = vim.fn.exepath("ghci") ~= "" and vim.fn.exepath("ghci") or "ghci"
        end
    }
    use 'folke/which-key.nvim'
    use {"lukas-reineke/indent-blankline.nvim", tag = '*', config = function()
        require("ibl").setup()
    end}



end)
