local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Markdown Preview
    {
        'MeanderingProgrammer/render-markdown.nvim',
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },            -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        opts = {},
    },

    -- Telescope
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
    },

    -- Nightfox
    { "EdenEast/nightfox.nvim" },

    -- Vague
    { "vague-theme/vague.nvim" },

    -- Darkearth
    {
        "ptdewey/darkearth-nvim",
        priority = 1000,
    },

    -- Nightwolf
    {
        "ricardoraposo/nightwolf.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
    },

    -- Oasis
    {
        "uhs-robert/oasis.nvim",
        lazy = false,
        priority = 1000,
    },

    -- No Clown Fiesta
    { "aktersnurra/no-clown-fiesta.nvim" },

    -- Neomodern
    { "casedami/neomodern.nvim" },

    -- Melange Colorscheme
    { "savq/melange-nvim" },

    -- Gruvbox Colorscheme
    {
        'f4z3r/gruvbox-material.nvim',
        name = 'gruvbox-material',
        lazy = false,
        priority = 1000,
        opts = {},
    },

    -- RosePine Colorscheme
    {
        "rose-pine/neovim",
        name = "rose-pine",
    },

    -- TreeSitter
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        branch = "main",
        build = ":TSUpdate"
    },

    -- UndoTree
    -- { "mbbill/undotree" }, -- Vim version

    -- LSP
    { 'neovim/nvim-lspconfig' },
    { 'mason-org/mason.nvim', },
    {
        'mason-org/mason-lspconfig.nvim',
        dependencies = { 'neovim/nvim-lspconfig' },
    },
    {
        'VonHeikemen/lsp-zero.nvim',
        branch = 'v3.x'
    },

    -- Debugger
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "theHamsta/nvim-dap-virtual-text",
        },
    },

    -- Autocompletion
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/nvim-cmp' },

    -- Code Snippets
    { 'L3MON4D3/LuaSnip' },
    { 'saadparwaiz1/cmp_luasnip' },
    { 'hrsh7th/cmp-nvim-lsp-signature-help' },

    -- Start Screen
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },

    -- Autoclose
    {
        'm4xshen/autoclose.nvim',
        config = function()
            require("autoclose").setup({})
        end
    },

    -- Exlporer
    {
      "nvim-tree/nvim-tree.lua",
      version = "*",
      lazy = false,
      dependencies = {
        "nvim-tree/nvim-web-devicons",
      },
      config = function()
        require("nvim-tree").setup {}
      end,
    },

    -- The line at the bottom
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },

    -- Code Folding
    {
        'kevinhwang91/nvim-ufo',
        dependencies = 'kevinhwang91/promise-async'
    }
})
