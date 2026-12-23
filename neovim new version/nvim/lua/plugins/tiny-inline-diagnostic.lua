require("tiny-inline-diagnostic").setup({
    preset = "ghost",
    options = {
        show_source = {
            enabled = true,
            if_many = true,
        },
        throttle = 50,
        softwrap = 30,
        multilines = {
            enabled = true,
            always_show = true,
            trim_whitespaces = true,
            tabstop = 4,
        },
        show_all_diags_on_cursorline = true,
        enable_on_insert = false,
        enable_on_select = true,
        overflow = {
            mode = "wrap",
            padding = 0,
        },
        break_line = {
            enabled = true,
            after = 30,
        },
    },
})
