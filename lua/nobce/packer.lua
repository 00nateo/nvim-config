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

    -- Theme
    use({'sainnhe/gruvbox-material',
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

    -- Harpoon
    use('theprimeagen/harpoon')

    -- Neotree
    use {"nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        requires = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        }
    }
    
    -- OIL!!!!
    use {
        "stevearc/oil.nvim",
        config = function()
            require("oil").setup()
        end
    }

    -- Tree sitter
    use{'nvim-treesitter/nvim-treesitter',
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
    use({"zbirenbaum/copilot.lua",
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
    use({"olimorris/codecompanion.nvim",
        requires = {
            "nvim-lua/plenary.nvim",
        }
    })
    use {"akinsho/toggleterm.nvim", tag = '*', config = function()
        require("toggleterm").setup()
    end}

    -- Bottom Line
    use{'nvim-lualine/lualine.nvim',
        requires = { 'nvim-tree/nvim-web-devicons', opt = true }
    }
    use{'akinsho/bufferline.nvim', tag = "*",
        requires = 'nvim-tree/nvim-web-devicons'
    }
    use ('folke/which-key.nvim') 

    use {"lukas-reineke/indent-blankline.nvim", tag = '*', config = function()
        require("ibl").setup()
    end}

    use {'karb94/neoscroll.nvim', tag = '*', config = function()
        require('neoscroll').setup({
            mappings = {                 -- Keys to be mapped to their corresponding default scrolling animation
                -- '<C-u>', '<C-d>',
                -- '<C-b>', '<C-f>',
            },
            hide_cursor = true,          -- Hide cursor while scrolling
            stop_eof = true,             -- Stop at <EOF> when scrolling downwards
            respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
            cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
            duration_multiplier = 1.0,   -- Global duration multiplier
            easing = 'linear',           -- Default easing function
            pre_hook = nil,              -- Function to run before the scrolling animation starts
            post_hook = nil,             -- Function to run after the scrolling animation ends
            performance_mode = false,    -- Disable "Performance Mode" on all buffers.
            ignored_events = {           -- Events ignored while scrolling
                'WinScrolled', 'CursorMoved'
            },
        })

    end}
    use {'m4xshen/autoclose.nvim', tag = '*', config = function()
        require("autoclose").setup()
    end}

    use 'theprimeagen/vim-be-good'


    -- use {'chrisgrieser/nvim-origami', tag = '*', config = function() 
    --     -- default settings
    --     require("origami").setup {
    --         useLspFoldsWithTreesitterFallback = true,
    --         pauseFoldsOnSearch = true,
    --         foldtext = {
    --             enabled = true,
    --             padding = 3,
    --             lineCount = {
    --                 template = "%d lines", -- `%d` is replaced with the number of folded lines
    --                 hlgroup = "Comment",
    --             },
    --             diagnosticsCount = true, -- uses hlgroups and icons from `vim.diagnostic.config().signs`
    --             gitsignsCount = true, -- requires `gitsigns.nvim`
    --             disableOnFt = { "snacks_picker_input" }, ---@type string[]
    --         },
    --         autoFold = {
    --             enabled = false,
    --             kinds = { "comment", "imports" }, ---@type lsp.FoldingRangeKind[]
    --         },
    --         foldKeymaps = {
    --             setup = true, -- modifies `h`, `l`, `^`, and `$`
    --             closeOnlyOnFirstColumn = false, -- `h` and `^` only close in the 1st column
    --             scrollLeftOnCaret = false, -- `^` should scroll left (basically mapped to `0^`)
    --         },
    --     }
    -- end}
    use {"let-def/texpresso.vim"}
    use {"lervag/vimtex"}
    use({
        'MeanderingProgrammer/render-markdown.nvim',
        after = { 'nvim-treesitter' },
        requires = { 'nvim-mini/mini.nvim', opt = true },            -- if you use the mini.nvim suite
        -- requires = { 'nvim-mini/mini.icons', opt = true },        -- if you use standalone mini plugins
        -- requires = { 'nvim-tree/nvim-web-devicons', opt = true }, -- if you prefer nvim-web-devicons
        config = function()
            require('render-markdown').setup({
                code = {
                    enabled = true
                }
            })
        end,
    })
    use{'rachartier/tiny-inline-diagnostic.nvim'}




end)
