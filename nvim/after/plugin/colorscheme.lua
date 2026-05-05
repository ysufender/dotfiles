local function Gruvbox()
    require("gruvbox-material").setup({
        italics = true,
        contrast = "medium",
        comments = {
            italics = true,
        },
        background = {
            transparent = false,
        },
        float = {
            force_background = false,
            background_color = nil,
        },
        signs = {
            force_background = false,
            background_color = nil,
        },
        customize = nil,
    })
    vim.cmd.colorscheme("gruvbox-material")
end

local function Neomodern()
    require("neomodern").setup({
        bg = "default",
        theme = "hojicha", -- moon, iceclimber, gyokuro, roseprime, hojicha
    })
    require("neomodern").load()
end

local function NoClownFiesta()
    require("no-clown-fiesta").setup({
        theme = "dark", -- dark, dim, light
        transparent = false,
        styles = {
            comments = {},
            functions = {},
            keywords = {},
            lsp = {},
            match_paren = {},
            type = {},
            variables = {},
        },
    })
    vim.cmd.colorscheme("no-clown-fiesta")
end

local function Oasis()
    -- night, moonlight, midnight, abyss,
    -- starlight, desert, sol, canyon,
    -- dune, cactus, mirage, lagoon,
    -- luna, twilight, rose
    require("oasis").setup({
        style = "desert",
        dark_style = nil,
        light_style = nil,
        light_intensity = 3,
        use_legacy_comments = false,
        themed_syntax = true,

        styles = {
            bold = true,
            italic = true,
            underline = true,
            undercurl = true,
            strikethrough = true,
        },

        transparent = false,
        terminal_colors = true,
        match_paren_bg = false,

        contrast = {
            min_ratio = 5.8,
            force_aaa = false,
        },

        palette_overrides = {},
        highlight_overrides = {},

        integrations = {
            default_enabled = true,
            plugins = {
                fzf_lua = nil,
                gitsigns = nil,
                lazy = true,
                mini = nil,
                render_markdown = nil,
                snacks = nil,
                which_key = nil,
            },
        },
    })
    vim.cmd.colorscheme("oasis")
end

local function Nightwolf()
    require("nightwolf").setup({
        theme = "dark-gray", -- 'black', 'dark-blue', 'gray', 'dark-gray', 'light'
        italic = true,
        transparency = false,
        palette_overrides = {},
        highlight_overrides = {},
    })
    vim.cmd.colorscheme("nightwolf")
end

local function SetColors()
    -- Rosepine
	-- vim.cmd.colorscheme("rose-pine")
	-- vim.cmd.colorscheme("rose-pine-main")
    -- vim.cmd.colorscheme("rose-pine-moon")
	-- vim.cmd.colorscheme("rose-pine-dawn")

    -- Gruvbox
    Gruvbox()

    -- Melange
    -- vim.cmd.colorscheme("melange")

    -- Neomodern
    -- Neomodern()

    -- No Clown Fiesta
    -- NoClownFiesta()

    -- Oasis
    -- Oasis()

    -- Nightwolf
    -- Nightwolf()

	-- Transparent Background
	-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

SetColors()
