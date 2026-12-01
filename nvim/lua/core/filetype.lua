local group = vim.api.nvim_create_augroup('FileTypeSettings', { clear = true })

local function set_ft_opts(pattern, opts)
    vim.api.nvim_create_autocmd('FileType', {
        group = group,
        pattern = pattern,
        callback = function()
            for k, v in pairs(opts) do
                vim.opt_local[k] = v
            end
        end,
    })
end

vim.cmd('filetype plugin indent on')

set_ft_opts({ 'lua', 'python' }, { tabstop = 4, shiftwidth = 4, softtabstop = 4, textwidth = 120 })
set_ft_opts({ 'php', 'ruby', 'less', 'sass', 'scss', 'css' }, { tabstop = 2, shiftwidth = 2, softtabstop = 2, textwidth = 120 })
set_ft_opts({ 'json', 'jsonnet' }, { tabstop = 2, shiftwidth = 2, softtabstop = 2, expandtab = true })
set_ft_opts('go', { tabstop = 4, shiftwidth = 4, softtabstop = 4, textwidth = 120, expandtab = false })
set_ft_opts({ 'html', 'htmldjango', 'xhtml', 'haml', 'NvimTree' }, { tabstop = 2, shiftwidth = 2, softtabstop = 2, textwidth = 0 })
set_ft_opts('yaml', { tabstop = 2, shiftwidth = 2, softtabstop = 2, textwidth = 0, expandtab = true })
set_ft_opts(
    { 'javascript', 'javascript.jsx', 'javascriptreact', 'typescript', 'typescriptreact' },
    { tabstop = 2, shiftwidth = 2, softtabstop = 2, expandtab = true }
)
set_ft_opts('proto', { shiftwidth = 2, expandtab = true })

vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    group = group,
    pattern = '*.proto',
    callback = function()
        vim.bo.filetype = 'proto'
    end,
})
