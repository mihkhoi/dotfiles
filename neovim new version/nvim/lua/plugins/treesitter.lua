if vim.fn.has("win32") == 1 then
    require("nvim-treesitter.install").compilers = { "gcc", "clang", "zig", "cl" }
end

require("nvim-treesitter.configs").setup({
    ensure_installed = {
        "lua",
        "c",
        "cpp",
        "rust",
        "go",
        "gomod",
        "gosum",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "vue",
        "svelte",
        "astro",
        "dart",
        "java",
        "kotlin",
        "c_sharp",
        "php",
        "ruby",
        "zig",
        "python",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
        "sql",
        "dockerfile",
        "xml",
        "bash",
        "regex",
        "gitignore",
        "vim",
        "vimdoc",
    },
    sync_install = false,
    auto_install = false,

    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
        disable = function(_, buf)
            return vim.b[buf].bigfile == true
        end,
    },

    -- Tắt treesitter indent (chậm 10-16ms mỗi lần Enter trên file Dart/Java lớn); dùng smartindent + conform.nvim mượt hơn ~20 lần
    indent = {
        enable = false,
    },

    textobjects = {
        select = {
            enable = true,
            lookahead = true,
            keymaps = {
                ["af"] = { query = "@function.outer", desc = "Select outer function" },
                ["if"] = { query = "@function.inner", desc = "Select inner function" },
                ["ac"] = { query = "@class.outer", desc = "Select outer class" },
                ["ic"] = { query = "@class.inner", desc = "Select inner class" },
                ["aa"] = { query = "@parameter.outer", desc = "Select outer argument" },
                ["ia"] = { query = "@parameter.inner", desc = "Select inner argument" },
            },
        },
        move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
                ["]f"] = { query = "@function.outer", desc = "Next function start" },
                ["]c"] = { query = "@class.outer", desc = "Next class start" },
            },
            goto_previous_start = {
                ["[f"] = { query = "@function.outer", desc = "Prev function start" },
                ["[c"] = { query = "@class.outer", desc = "Prev class start" },
            },
        },
    },
})
