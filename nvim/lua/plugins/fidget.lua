return {
    'j-hui/fidget.nvim',
    event = 'LspAttach',
    opts = {
        progress = {
            display = {
                done_icon = '[✓]',
            },
        },
        notification = {
            view = {
                stack_upwards = false,
            },
        },
    },
}
