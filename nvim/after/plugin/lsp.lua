local lsp_zero = require('lsp-zero')
local mason = require("mason")
local masonreg = require("mason-registry")
local lspconfig = require("lspconfig")
local masonlsp = require("mason-lspconfig")
local cmp = require("cmp")
local cmplsp = require("cmp_nvim_lsp")
local luasnip = require("luasnip")
local ufo = require("ufo")

local capabilities = vim.lsp.protocol.make_client_capabilities()

local MasonLsps = function()
	local lsp = {}
	for _, pkg_info in ipairs(masonreg.get_installed_packages()) do
		for _, type in ipairs(pkg_info.spec.categories) do
			if type == "LSP" then
				table.insert(lsp, pkg_info.name)
			end
		end
	end
	return lsp
end

lsp_zero.on_attach(function(_, bufnr)
    local opts = {
        buffer = bufnr,
        remap = false
    }

    vim.keymap.set('n', '<leader>fr', '<cmd>Telescope lsp_references<cr>', opts)
    vim.keymap.set("n", "<leader>k", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>fd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>fm", vim.lsp.buf.format, opts)
    vim.keymap.set("n", "I", vim.diagnostic.open_float)
end)

--
-- LSP
--
mason.setup()
masonlsp.setup({
    ensure_installed = {
        -- "omnisharp",
        "clangd",
        -- "cmake",
        -- "neocmake",
        -- "glsl_analyzer",
        "lua_ls",
        -- "pkbuild_language_server",
        -- "bashls",
        -- "marksman",
        -- "sqls",
        -- "v_analyzer",
        -- "lemminx",
        "zls",
        -- "hls",
        -- "arduino_language_server",
        -- "rust_analyzer",
        "ada_language_server",
    },
})

--lspconfig["effektls"].setup({
--    on_attach = function(client, bufnr)
--        client.server_capabilities.textDocumentSync.save.includeText = true
--    end
--})
vim.lsp.enable("effektls")

-- Code Folding
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
capabilities.textDocument.foldingRange = {
    dynamicRegistration = false,
    lineFoldingOnly = true
}

vim.keymap.set("n", "<leader>fl", "za")
ufo.setup()

-- Mason changed a bit
capabilities = vim.tbl_deep_extend("force", capabilities, cmplsp.default_capabilities())
for _, lsp in ipairs(MasonLsps()) do
    vim.lsp.config[lsp] = {
        capabilities = capabilities,
        on_attach = on_attach,
        handlers = handlers,
    }
end

-- deprecated
--masonlsp.setup_handlers({
--    function(server_name)
--        lspconfig[server_name].setup({
--            capabilities = cmplsp.default_capabilities(),
--        })
--    end,
--})

----
-- Autocompletion
--
cmp.setup({
    mapping = {
        --["<C-f>"] = cmp_action.luasnip_jump_forward(),
        --["<C-b>"] = cmp_action.luasnip_jump_backward(),
        ["<C-k>"] = cmp.mapping.scroll_docs(-4),
        ["<C-j>"] = cmp.mapping.scroll_docs(4),
        ["<CR>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                if luasnip.expandable() then
                   luasnip.expand()
                else
                    cmp.confirm({
                        select = true,
                        --behavior = cmp.ConfirmBehavior.Replace,
                    })
                end
            else
                fallback()
            end
        end),

        ["<C-c>"] = cmp.mapping(function()
            if cmp.visible() then
                cmp.close()
            else
                cmp.complete()
            end
        end),

        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.locally_jumpable(1) then
            luasnip.jump(1)
          else
            fallback()
          end
        end, { "i", "s" }),

        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.locally_jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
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

    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "nvim_lsp_signature_help" },
        { name = "lsp-zero" },
    },

    -- Select the first item automatically
    preselect = "item",
    completion = {
        --autocomplete = false,
        completeopt = "menu,menuone,noinsert"
    },
})
