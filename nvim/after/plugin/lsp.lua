local lsp_zero = require('lsp-zero')
local mason = require("mason")
local masonlsp = require("mason-lspconfig")
local lspconfig = require("lspconfig")
local cmp = require("cmp")
local cmplsp = require("cmp_nvim_lsp")
local cmp_action = lsp_zero.cmp_action()
local luasnip = require("luasnip")

lsp_zero.on_attach(function(client, bufnr)
    local opts = {
        buffer = bufnr,
        remap = false
    }

    vim.keymap.set('n', '<leader>fr', '<cmd>Telescope lsp_references<cr>', opts)
    vim.keymap.set("n", "<leader>k", function() vim.lsp.buf.hover() end, opts)
    vim.keymap.set("n", "<leader>fd", function() vim.lsp.buf.definition() end, opts)
    vim.keymap.set("n", "<leader>rn", function() vim.lsp.buf.rename() end, opts)
    vim.keymap.set("n", "<leader>fm", function() vim.lsp.buf.format() end, opts)
end)

--
-- LSP
--
mason.setup()
masonlsp.setup({
    ensure_installed = {
        "omnisharp",
        "clangd",
        "cmake",
        -- "glsl_analyzer",
        "lua_ls",
        -- "marksman",
        -- "sqls",
        -- "v_analyzer",
        -- "lemminx",
        -- "zls",
        -- "rust_analyzer"
    },
})
masonlsp.setup_handlers({
    function(server_name)
        lspconfig[server_name].setup({
            capabilities = cmplsp.default_capabilities(),
        })
    end,
})

--
-- Autocompletion
--
cmp.setup({
    mapping = {
        --['<C-p>'] = cmp.mapping.select_prev_item({behavior = 'select'}),
        --['<C-n>'] = cmp.mapping.select_next_item({behavior = 'select'}),
        ["<Tab>"] = cmp.mapping.select_next_item({ behaviour = "select" }),
        ["<C-f>"] = cmp_action.luasnip_jump_forward(),
        ["<C-b>"] = cmp_action.luasnip_jump_backward(),
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        --["<C-c>"] = cmp.mapping.complete(),
        ["<C-c>"] = cmp.mapping(function()
            if cmp.visible() then
                cmp.close()
            else
                cmp.complete()
            end
        end)
    },

    enabled = function()
        local context = require("cmp.config.context")

        if vim.api.nvim_get_mode().mode == "c" then
            return true
        else
            return not context.in_treesitter_capture("comment")
                and not context.in_syntax_group()
        end
    end,

    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end
    },

    -- Select the first item automatically
    preselect = "item",
    completion = {
        autocomplete = false,
        completeopt = "menu,menuone,noinsert"
    },
})
