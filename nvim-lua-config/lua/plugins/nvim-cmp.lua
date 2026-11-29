return {
    'hrsh7th/nvim-cmp',

    dependencies = {
        'hrsh7th/cmp-path',
        'hrsh7th/cmp-buffer',
        'hrsh7th/cmp-nvim-lsp',

        'L3MON4D3/LuaSnip',
        'saadparwaiz1/cmp_luasnip',

        'onsails/lspkind.nvim',
    },

    config = function()
        -- Completion menu appearance
        vim.opt.completeopt = 'menu,menuone,noselect'
        vim.o.winborder = 'double'

        local lspkind = require('lspkind')
        lspkind.init({})

        local luaSnip = require('luasnip')
        require('luasnip.loaders.from_vscode').lazy_load()

        local cmp = require('cmp')
        cmp.setup({
            snippet = {
                expand = function(args)
                    luaSnip.lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-k>'] = cmp.mapping.select_prev_item(), -- previous suggestion
                ['<C-j>'] = cmp.mapping.select_next_item(), -- next suggestion
                ['<C-b>'] = cmp.mapping.scroll_docs(-4),    -- scroll preview up
                ['<C-f>'] = cmp.mapping.scroll_docs(4),     -- scroll preview down
                ['<C-Space>'] = cmp.mapping.complete(),     -- show completion suggestions
                ['<C-e>'] = cmp.mapping.abort(),            -- close completion window
                ['<CR>'] = cmp.mapping.confirm({ select = false }),
                ['<Tab>'] = cmp.mapping(
                    function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luaSnip.expand_or_locally_jumpable() then
                            luaSnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end,
                    {'i', 's'}
                ),
                ['<S-Tab>'] = cmp.mapping(
                    function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luaSnip.locally_jumpable(-1) then
                            luaSnip.jump(-1)
                        else
                            fallback()
                        end
                    end,
                    {'i', 's'}
                ),
            }),
            sources = cmp.config.sources({
                { name = 'nvim_lsp'},
                { name = 'luasnip'},
                { name = 'path' },
                { name = 'buffer' },
            }),
            formatting = {
                fields = {'abbr', 'icon', 'kind', 'menu'},
                format = lspkind.cmp_format({
                    maxwidth = {
                        menu = 50,
                        abbr = 50,
                    },
                    ellipsis_char = '...',
                    show_labelDetails = true,
                    menu = {
                        nvim_lsp = '[LSP] ',
                        luasnip = '[Snip]',
                        path = '[Path] ',
                        buffer = '[Buf] ',
                    },
                }),
            },
        })
    end,
}
