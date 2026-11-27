local is_windows = vim.fn.has("win32") == 1

local install_path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(install_path) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        install_path
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(install_path)

-- Autocommand that reloads neovim whenever you save the plugins.lua file
--vim.cmd([[
--augroup lazy_user_config
--autocmd!
--autocmd BufWritePost plugins.lua source <afile> | PackerSync
--augroup end
--]])

local plugins = {
    {
        'akinsho/bufferline.nvim',
        dependencies = {
            { 'nvim-tree/nvim-web-devicons', lazy = true },
            { 'moll/vim-bbye', lazy = false },
        },
        config = function()
            require("plugins.bufferline")
        end,
    },

    {
        "sindrets/diffview.nvim",
        dependencies = {
            { 'nvim-tree/nvim-web-devicons', lazy = true },
        },
    },

    {
        "godlygeek/tabular",
        event = "VeryLazy",
    },

    {
        "tiagovla/scope.nvim",
        event = "VeryLazy",
        opts = {},
    },

    {
        'nvim-tree/nvim-tree.lua',
        dependencies = { 'nvim-tree/nvim-web-devicons', lazy = true },
        config = function()
            require("plugins.nvim-tree")
        end,
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
        dependencies = {
            { 'nvim-tree/nvim-web-devicons', lazy = true },
        },
    },

    -- colorschemes
    { 'whatyouhide/vim-gotham', lazy = true },
    { 'cocopon/iceberg.vim', lazy = true },
    { 'nordtheme/vim', lazy = true },
    { 'nyoom-engineering/oxocarbon.nvim', lazy = true },
    { 'lunarvim/colorschemes', lazy = true },
    { 'rebelot/kanagawa.nvim', lazy = true },
    { 'folke/tokyonight.nvim', lazy = true },
    { 'diegoulloao/neofusion.nvim', lazy = true},

    -- {
    --     'xiyaowong/transparent.nvim',
    --     config = function()
    --         require("plugins.transparent")
    --     end,
    -- },

    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons', lazy = true },
        config = function()
            require("plugins.lualine")
        end,
    },

    {
        'lewis6991/gitsigns.nvim',
        config = function()
            require("plugins.gitsigns")
        end,
    },

    {
        "NeogitOrg/neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",         -- required
            "sindrets/diffview.nvim",        -- optional - Diff integration

            -- Only one of these is needed.
            -- "nvim-telescope/telescope.nvim", -- optional
            -- "ibhagwan/fzf-lua",              -- optional
            -- "echasnovski/mini.pick",         -- optional
            "folke/snacks.nvim",             -- optional
        },
        config = true
    },

    -- LSP
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            'mason-org/mason.nvim',
            'mason-org/mason-lspconfig.nvim',
        },
        config = function()
            require("plugins.lsp")
        end,
    },

    -- cmp
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-nvim-lua",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "saadparwaiz1/cmp_luasnip",
            "L3MON4D3/LuaSnip",
        },
        config = function()
            require("plugins.cmp")
        end,
    },

    {
        "zbirenbaum/copilot.lua",
        config = function()
            -- for zbirenbaum/copilot-cmp
            require("copilot").setup({
                suggestion = { enabled = false },
                panel = { enabled = false },
            })
        end,
    },

    {
        "zbirenbaum/copilot-cmp",
        dependencies = {
            "hrsh7th/nvim-cmp",
            "zbirenbaum/copilot.lua",
        },
        config = function ()
            require("copilot_cmp").setup()
        end,
    },

    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = {
            { "zbirenbaum/copilot.lua" }, -- or github/copilot.vim
            { "nvim-lua/plenary.nvim", branch = "master" }, -- for curl, log and async functions
        },
        build = not is_windows and "make tiktoken" or nil, -- Only on MacOS or Linux
        opts = {
            -- See Configuration section for options
        },
        -- See Commands section for default commands if you want to lazy load on them
    },

    {
        "L3MON4D3/LuaSnip",
        dependencies = { "rafamadriz/friendly-snippets" },
        config = function()
            require("plugins.luasnip")
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter",
        -- parsers need tree-sitter CLI and a C compiler, which Windows lacks
        enabled = not is_windows,
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("plugins.treesitter")
        end,
    },

    {
        'MeanderingProgrammer/render-markdown.nvim',
        opts = {},
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    },

    {
        "sammaji/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        opts = {},
        -- no `build` needed: lazy.nvim runs the plugin's build.lua, which
        -- downloads a prebuilt server binary (no Node.js required).
        keys = {
            { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Markdown Preview" },
        },
    },

    -- {
    --     "lukas-reineke/indent-blankline.nvim",
    --     main = "ibl",
    --     ---@module "ibl"
    --     ---@type ibl.config
    --     opts = {},
    -- },

    {
        "kylechui/nvim-surround",
        version = "*",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({
                -- Configuration here, or leave empty to use defaults
            })
        end,
    },

    -- {
    --     'nvim-telescope/telescope.nvim',
    --     tag = '0.1.8',
    --     dependencies = { 'nvim-lua/plenary.nvim' },
    --     config = function()
    --         require("plugins.telescope")
    --     end,
    -- },

    {
        'tzachar/local-highlight.nvim',
        dependencies = { 'folke/snacks.nvim' },
        config = function()
            require("plugins.local-highlight")
        end,
    },

    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        -- config = function()
        --     require("plugins.snacks").config()
        -- end,
        opts = function()
            return require("plugins.snacks").opts
        end,
        keys = function()
            return require("plugins.snacks").keys
        end,
    },

    {
        "christoomey/vim-tmux-navigator",
        cmd = {
            "TmuxNavigateLeft",
            "TmuxNavigateDown",
            "TmuxNavigateUp",
            "TmuxNavigateRight",
            "TmuxNavigatePrevious",
        },
        keys = {
            { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
            { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
            { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
            { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
            { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
        },
    },

    {
        "Punity122333/hexinspector.nvim",
        cmd = { "HexEdit", "HexInspect" },
        keys = {
            { "<leader>zx", function() require("hexinspector").open() end, desc = "Hex Editor" },
            {
                "<leader>zX",
                function()
                    vim.ui.input({ prompt = "File path: ", default = vim.fn.expand("%:p") }, function(input)
                        if input and input ~= "" then
                            require("hexinspector").open(input)
                        end
                    end)
                end,
                desc = "Hex Editor (Pick File)",
            },
        },
        opts = {
            -- All options are optional. Shown below are the defaults.
            -- bytes_per_line = 24,
            -- max_undo = 200,
            -- max_memory_file = 64 * 1024 * 1024,
            -- colors = {
                --   bg           = "#1a1b26",
                --   info_bg      = "#1a1b26",
                --   border       = "#115e72",
                --   addr         = "#565f89",
                --   hex          = "#c0caf5",
                --   ascii        = "#9ece6a",
                --   null         = "#3b4261",
                --   cursor_bg    = "#28344a",
                --   cursor_line_bg = "#1e2030",
                --   float        = "#ff9e64",
                --   int          = "#bb9af7",
                --   uint         = "#7dcfff",
                --   title        = "#7aa2f7",
                --   search       = "#f7768e",
                --   modified     = "#f7768e",
                --   selection_bg = "#2d4f67",
        },
    },
}

-- Use a protected call so we don't error out on first use
require("lazy").setup(plugins, {
    rocks = {
        -- oxocarbon.nvim ships a rockspec, which makes lazy.nvim build
        -- hererocks/luarocks. There is no build environment on Windows.
        enabled = not is_windows,
    },
})

-- Have packer use a popup window
-- packer.init({
--     display = {
--         open_fn = function()
--             return require("packer.util").float({ border = "rounded" })
--         end,
--     },
-- })

-- Install your plugins here
-- return packer.startup(function(use)
--     -- My plugins here
--     use "wbthomason/packer.nvim" -- Have packer manage itself
--     use "nvim-lua/popup.nvim" -- An implementation of the Popup API from vim in Neovim
--     use "nvim-lua/plenary.nvim" -- Useful lua functions used ny lots of plugins
-- 
--     use {
--         "akinsho/bufferline.nvim",
--         requires = {
--             {'nvim-tree/nvim-web-devicons', opt = true},
--             {'moll/vim-bbye', opt = false},
--         },
--     }
-- 
--     use 'nvim-tree/nvim-web-devicons'
--     use {
--         'nvim-tree/nvim-tree.lua',
--         requires = { 'nvim-tree/nvim-web-devicons', opt = true },
--     }
--     use {
--         'nvim-lualine/lualine.nvim',
--         requires = { 'nvim-tree/nvim-web-devicons', opt = true },
--     }
--     use {
--         'iamcco/markdown-preview.nvim',
--         run = 'cd app && npm install',
--         cmd = 'MarkdownPreview'
--     }
-- 
--     -- Colorscheme
--     use 'jaredgorski/fogbell.vim'
--     use 'whatyouhide/vim-gotham'
--     use 'cocopon/iceberg.vim'
--     use 'nordtheme/vim'
--     use 'lunarvim/colorschemes'
--     use 'rebelot/kanagawa.nvim'
--     use 'folke/tokyonight.nvim'
-- 
--     -- cmp plugins
--     use "hrsh7th/nvim-cmp" -- The completion plugin
--     use "hrsh7th/cmp-buffer" -- buffer completions
--     use "hrsh7th/cmp-path" -- path completions
--     use "hrsh7th/cmp-cmdline" -- cmdline completions
--     use "saadparwaiz1/cmp_luasnip" -- snippet completions
--     use "hrsh7th/cmp-nvim-lsp"
--     use "hrsh7th/cmp-nvim-lua"
-- 
--     -- Git
--     use "lewis6991/gitsigns.nvim"
-- 
--     -- snippets
--     use "L3MON4D3/LuaSnip" --snippet engine
--     use "rafamadriz/friendly-snippets" -- a bunch of snippets to use
-- 
--     -- LSP
--     use {
--         "williamboman/mason.nvim",
--         "williamboman/mason-lspconfig.nvim",
--         "neovim/nvim-lspconfig",
--     }
-- 
--     -- Comment
--     use "numToStr/Comment.nvim"
--     use "JoosepAlviste/nvim-ts-context-commentstring"
-- 
--     -- Cursorline
--     use "tzachar/local-highlight.nvim"
-- 
--     -- Telescope
--     use {
--         "nvim-telescope/telescope.nvim",
--         requires = { {'nvim-lua/plenary.nvim'} },
--     }
-- 
--     -- Treesitter
--     use {
--         "nvim-treesitter/nvim-treesitter",
--         run = ":TSUpdate",
--     }
--     use "nvim-treesitter/playground"
-- 
--     -- Automatically set up your configuration after cloning packer.nvim
--     -- Put this at the end after all plugins
--     if PACKER_BOOTSTRAP then
--         require("packer").sync()
--     end
-- end)
