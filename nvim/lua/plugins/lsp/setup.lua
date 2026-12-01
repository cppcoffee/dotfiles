return {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
        'williamboman/mason.nvim',
        'williamboman/mason-lspconfig.nvim',
        'hrsh7th/cmp-nvim-lsp',
        'nvim-telescope/telescope.nvim',
    },
    config = function()
        require('mason').setup({
            ui = {
                border = 'rounded',
            }
        })

        vim.lsp.log.set_level('error')

        local rounded = { border = 'rounded' }
        vim.diagnostic.config({ float = rounded })

        local fmt_group = vim.api.nvim_create_augroup('LspFormatting', { clear = true })
        local map_group = vim.api.nvim_create_augroup('LspMappings', { clear = true })

        vim.api.nvim_create_autocmd('LspAttach', {
            group = map_group,
            callback = function(ev)
                local client = vim.lsp.get_client_by_id(ev.data.client_id)
                local bufnr = ev.buf
                local opts = { noremap = true, silent = true, buffer = bufnr }

                vim.keymap.set('n', 'gd', function() require('telescope.builtin').lsp_definitions() end, opts)
                vim.keymap.set('n', 'gi', function() require('telescope.builtin').lsp_implementations() end, opts)
                vim.keymap.set('n', 'gr', function() require('telescope.builtin').lsp_references() end, opts)
                vim.keymap.set('n', 'gt', function() require('telescope.builtin').lsp_type_definitions() end, opts)
                vim.keymap.set('n', 'K', function() vim.lsp.buf.hover(rounded) end, opts)
                vim.keymap.set('n', '<C-k>', function() vim.lsp.buf.signature_help(rounded) end, opts)
                vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
                vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)

                -- diagnostic
                vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
                vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
                vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, opts)
                vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, opts)

                -- format
                vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, opts)

                if client and client:supports_method('textDocument/formatting') then
                    vim.api.nvim_clear_autocmds({ group = fmt_group, buffer = bufnr })
                    vim.api.nvim_create_autocmd('BufWritePre', {
                        group = fmt_group,
                        buffer = bufnr,
                        callback = function()
                            vim.lsp.buf.format({ bufnr = bufnr })
                        end,
                    })
                end
            end,
        })

        local servers = {
            eslint = {},
            pyright = {},
            yamlls = {
                settings = {
                    yaml = {
                        keyOrdering = false
                    }
                }
            },
            clangd = {},
            jsonls = {},
            bashls = {},
            dockerls = {},
            gopls = {
                settings = {
                    gopls = {
                        gofumpt = true,
                        usePlaceholders = true,
                        codelenses = {
                            gc_details = true,
                        },
                        hints = {
                            rangeVariableTypes = true,
                            parameterNames = true,
                            constantValues = true,
                            assignVariableTypes = true,
                            compositeLiteralFields = true,
                            compositeLiteralTypes = true,
                            functionTypeParameters = true,
                        },
                    },
                },
            },
            lua_ls = {
                settings = {
                    Lua = {
                        workspace = {
                            checkThirdParty = false,
                        },
                    }
                }
            },
            rust_analyzer = {
                settings = {
                    ['rust-analyzer'] = {
                        diagnostics = {
                            disabled = { 'unresolved-proc-macro' },
                        },
                        cargo = {
                            loadOutDirsFromCheck = true,
                            buildScripts = {
                                enable = true,
                            },
                        },
                        procMacro = {
                            enable = true,
                        },
                        inlayHints = {
                            closureReturnTypeHints = {
                                enable = true
                            },
                        },
                        cache = {
                            warmup = false,
                        },
                    },
                },
            },
        }

        local capabilities = vim.lsp.protocol.make_client_capabilities()
        local has_cmp_lsp, cmp_lsp = pcall(require, 'cmp_nvim_lsp')
        if has_cmp_lsp then
            capabilities = cmp_lsp.default_capabilities(capabilities)
        end
        vim.lsp.config('*', { capabilities = capabilities })

        for server_name, server_opts in pairs(servers) do
            if next(server_opts) ~= nil then
                vim.lsp.config(server_name, server_opts)
            end
            vim.lsp.enable(server_name)
        end
    end
}
