local telescope = require("telescope")

telescope.setup({
    defaults = {
        prompt_prefix = "   ",
        selection_caret = " ❯ ",
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
            horizontal = {
                prompt_position = "top",
                preview_width = 0.55,
            },
            width = 0.87,
            height = 0.82,
        },
        file_ignore_patterns = {
            "node_modules",
            "%.git[\\/]",
            "target[\\/]",
            "build[\\/]",
            "%.dart_tool[\\/]",
            "%.gradle[\\/]",
            "__pycache__[\\/]",
        },
    },
})
