require("nvim-tree").setup({
    auto_reload_on_write = true,
    disable_netrw = true,
    hijack_cursor = true,
    hijack_netrw = true,
    prefer_startup_root = true,
    sync_root_with_cwd = true,
    reload_on_bufenter = false,
    respect_buf_cwd = true,
    select_prompts = true,
    sort = {
        sorter = "name",
        folders_first = true,
    },
    view = {
        cursorline = true,
        debounce_delay = 50,
        width = 27,
        side = "left",
        signcolumn = "yes",
    },
    renderer = {
        add_trailing = true,
        group_empty = true,
        highlight_git = true,
        full_name = true,
        indent_width = 2,
        indent_markers = {
            enable = true,
            inline_arrows = true,
        },
        icons = {
            glyphs = {
                default = "",
                symlink = "",
                folder = {
                    default = "",
                    empty = "",
                    empty_open = "",
                    open = "",
                    symlink = "",
                    symlink_open = "",
                    arrow_open = "",
                    arrow_closed = "",
                },
                git = {
                    unstaged = "✗",
                    staged = "✓",
                    unmerged = "",
                    renamed = "➜",
                    untracked = "★",
                    deleted = "",
                    ignored = "◌",
                },
            },
        },
    },
    update_focused_file = {
        enable = true,
        update_root = {
            enable = true,
        },
    },
    diagnostics = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = true,
        icons = {
            hint = "",
            info = "",
            warning = "",
            error = "",
        },
    },
    filters = {
        git_ignored = false,
        dotfiles = false,
    },
    filesystem_watchers = {
        enable = true,
        debounce_delay = 250,
        max_events = 100,
        -- Chặn theo dõi các thư mục build/cache (Flutter, Gradle, Maven, Node) để tránh bão sự kiện khi chạy frontend/backend
        ignore_dirs = function(path)
            local p = path:gsub("\\", "/")
            return p:match("/%.git$") ~= nil
                or p:match("/%.git/") ~= nil
                or p:match("/node_modules") ~= nil
                or p:match("/target") ~= nil
                or p:match("/build") ~= nil
                or p:match("/%.dart_tool") ~= nil
                or p:match("/%.gradle") ~= nil
                or p:match("/%.idea") ~= nil
                or p:match("/%.mvn") ~= nil
                or p:match("/dist") ~= nil
                or p:match("/__pycache__") ~= nil
                or p:match("/%.zig%-cache") ~= nil
                or p:match("/ios/Pods") ~= nil
        end,
    },
    git = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = true,
        timeout = 1000,
    },
    modified = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = true,
    },
})
