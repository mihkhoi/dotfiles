local notify = require("notify")
notify.setup({
    stages = "static",
    timeout = 2500,
    top_down = true,
    render = "compact",
    max_height = 6,
    background_colour = "#1e1e2e",
})
vim.notify = notify

require("noice").setup({
    cmdline = {
        enabled = true,
        view = "cmdline_popup",
    },
    lsp = {
        progress = {
            enabled = true,
            throttle = 250,
        },
        override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = false,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
        },
    },
    presets = {
        long_message_to_split = true,
    },
})
