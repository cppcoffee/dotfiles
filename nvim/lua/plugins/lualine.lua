return {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
        options = {
            disabled_filetypes = { 'NvimTree' },
            theme = 'auto',
            section_separators = '',
            component_separators = '',
            -- globalstatus = true,
        },
    },
}
