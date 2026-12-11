return {
    'github/copilot.vim',
    cmd = 'Copilot',
    event = 'InsertEnter',
    keys = {
        {
            '<leader>ct',
            function()
                local enabled = vim.g.copilot_suggestions_enabled ~= false
                vim.cmd(enabled and 'Copilot disable' or 'Copilot enable')
                vim.g.copilot_suggestions_enabled = not enabled
                vim.notify('Copilot suggestions ' .. (enabled and 'disabled' or 'enabled'))
            end,
            desc = 'Toggle Copilot suggestions',
        },
    },
}
