require("ibl").setup({
    indent = {
        char = "│",
        highlight = { "IblIndent" },
    },
    scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        highlight = { "IblScope" },
    },
    exclude = {
        filetypes = { "alpha", "NvimTree", "lazy", "mason", "Trouble", "toggleterm", "grug-far" },
    },
})
