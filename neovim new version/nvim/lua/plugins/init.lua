-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Themes
    {
        "dracula/vim",
        name = "dracula",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd("colorscheme dracula")
            local hl = vim.api.nvim_set_hl
            hl(0, "WinBar", { fg = "#bd93f9", bg = "#282a36", bold = true })
            hl(0, "WinBarNC", { fg = "#6272a4", bg = "#282a36" })
            -- Làm nổi bật khung LSP popup / gợi ý (cmp, hover, diagnostics) tách hẳn khỏi nền #282a36
            hl(0, "NormalFloat", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "FloatBorder", { fg = "#bd93f9", bg = "#191a21" })
            hl(0, "Pmenu", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "PmenuSel", { fg = "#f8f8f2", bg = "#44475a", bold = true })
            hl(0, "PmenuSbar", { bg = "#21222c" })
            hl(0, "PmenuThumb", { bg = "#bd93f9" })
            hl(0, "CmpNormal", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "CmpBorder", { fg = "#bd93f9", bg = "#191a21" })
            hl(0, "CmpDocBorder", { fg = "#8be9fd", bg = "#191a21" })
            hl(0, "CmpSel", { bg = "#44475a", bold = true })
            hl(0, "CmpItemMenu", { fg = "#9ea8d6", italic = true })
            hl(0, "CmpItemAbbrMatch", { fg = "#8be9fd", bold = true })
            hl(0, "CmpItemAbbrMatchFuzzy", { fg = "#8be9fd", bold = true })
            -- Màu menu phím tắt Space (which-key) tách nền rõ ràng theo tông Dracula
            hl(0, "WhichKeyNormal", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "WhichKeyBorder", { fg = "#bd93f9", bg = "#191a21" })
            hl(0, "WhichKeyTitle", { fg = "#bd93f9", bg = "#191a21", bold = true })
            hl(0, "WhichKey", { fg = "#8be9fd", bold = true })
            hl(0, "WhichKeyGroup", { fg = "#ff79c6", bold = true })
            hl(0, "WhichKeyDesc", { fg = "#f8f8f2" })
            hl(0, "WhichKeySeparator", { fg = "#6272a4" })
            -- Giao diện Telescope kiểu NvChad (tiêu đề dạng pill nổi màu Dracula)
            hl(0, "TelescopeNormal", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "TelescopeBorder", { fg = "#44475a", bg = "#191a21" })
            hl(0, "TelescopeResultsNormal", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "TelescopeResultsBorder", { fg = "#44475a", bg = "#191a21" })
            hl(0, "TelescopePreviewNormal", { fg = "#f8f8f2", bg = "#191a21" })
            hl(0, "TelescopePreviewBorder", { fg = "#44475a", bg = "#191a21" })
            hl(0, "TelescopePromptNormal", { fg = "#f8f8f2", bg = "#21222c" })
            hl(0, "TelescopePromptBorder", { fg = "#bd93f9", bg = "#21222c" })
            hl(0, "TelescopePromptPrefix", { fg = "#ff79c6", bg = "#21222c" })
            hl(0, "TelescopePromptTitle", { fg = "#191a21", bg = "#bd93f9", bold = true })
            hl(0, "TelescopeResultsTitle", { fg = "#191a21", bg = "#ff79c6", bold = true })
            hl(0, "TelescopePreviewTitle", { fg = "#191a21", bg = "#50fa7b", bold = true })
            hl(0, "TelescopeSelection", { fg = "#f8f8f2", bg = "#44475a", bold = true })
            -- Đường dẫn khối (indent-blankline scope) kiểu NvChad
            hl(0, "IblIndent", { fg = "#343746" })
            hl(0, "IblScope", { fg = "#bd93f9" })
        end,
    },
    { "joshdick/onedark.vim", lazy = true },

    -- Icons file & thư mục (ghi đè một số mã Nerd Font v3.2 mới để hiển thị đẹp trên mọi phiên bản Nerd Font, không bị dấu ?)
    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
        config = function()
            require("nvim-web-devicons").setup({
                override_by_extension = {
                    css = { icon = "", color = "#2965f1", cterm_color = "75", name = "Css" },
                    yaml = { icon = "", color = "#f55385", cterm_color = "204", name = "Yaml" },
                    yml = { icon = "", color = "#f55385", cterm_color = "204", name = "Yml" },
                    toml = { icon = "", color = "#9c4221", cterm_color = "124", name = "Toml" },
                    astro = { icon = "", color = "#ef8547", cterm_color = "209", name = "Astro" },
                },
                override_by_filename = {
                    [".clang-format"] = { icon = "", color = "#6d8086", cterm_color = "66", name = "ClangConfig" },
                    [".clang-tidy"] = { icon = "", color = "#6d8086", cterm_color = "66", name = "ClangConfig" },
                    [".prettierrc"] = { icon = "", color = "#4285f4", cterm_color = "33", name = "PrettierConfig" },
                    [".prettierrc.json"] = {
                        icon = "",
                        color = "#4285f4",
                        cterm_color = "33",
                        name = "PrettierConfig",
                    },
                    [".prettierrc.js"] = {
                        icon = "",
                        color = "#4285f4",
                        cterm_color = "33",
                        name = "PrettierConfig",
                    },
                    [".prettierignore"] = {
                        icon = "",
                        color = "#4285f4",
                        cterm_color = "33",
                        name = "PrettierIgnore",
                    },
                    ["vite.config.ts"] = { icon = "", color = "#ffa800", cterm_color = "214", name = "ViteConfig" },
                    ["vite.config.js"] = { icon = "", color = "#ffa800", cterm_color = "214", name = "ViteConfig" },
                },
            })
        end,
    },

    -- Startup Dashboard
    {
        "goolord/alpha-nvim",
        event = "VimEnter",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("plugins.alpha-nvim")
        end,
    },

    -- Statusline & Buffer Tabline (Lua)
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("plugins.lualine")
        end,
    },

    -- File Explorer (tự nạp khi bấm <C-n>, gọi lệnh hoặc mở thư mục)
    {
        "nvim-tree/nvim-tree.lua",
        cmd = { "NvimTreeToggle", "NvimTreeOpen", "NvimTreeFocus", "NvimTreeFindFile", "NvimTreeFindFileToggle" },
        keys = {
            { "<C-n>", "<cmd>NvimTreeFindFileToggle!<CR>", desc = "Toggle NvimTree" },
            { "<leader>e", "<cmd>NvimTreeFindFileToggle!<CR>", desc = "Explorer (NvimTree)" },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        init = function()
            if vim.fn.argc(-1) == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
                require("lazy").load({ plugins = { "nvim-tree.lua" } })
            end
        end,
        config = function()
            require("plugins.nvim-tree")
        end,
    },

    -- File Search (dùng rg & fd vừa cài)
    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Telescope find files" },
            { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Telescope live grep" },
            { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Telescope buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Telescope help tags" },
            { "<leader>f.", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
            { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Document symbols" },
            { "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", desc = "Workspace symbols" },
        },
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("plugins.telescope")
        end,
    },

    -- Mason & tự động cài toàn bộ LSP/Formatter/Debugger khi tải cấu hình về máy mới
    {
        "williamboman/mason.nvim",
        cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonUninstall", "MasonToolsInstall", "MasonToolsUpdate" },
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "WhoIsSethDaniel/mason-tool-installer.nvim",
        },
        config = function()
            require("plugins.mason")
        end,
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        cmd = { "LspInfo", "LspStart", "LspRestart", "LspStop", "LspLog" },
        dependencies = {
            "williamboman/mason.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            require("plugins.lsp")
        end,
    },

    -- Formatting bất đồng bộ khi lưu (không timeout khi :w)
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        keys = {
            {
                "<leader>f",
                function()
                    require("conform").format({ async = true, lsp_format = "fallback", timeout_ms = 5000 })
                end,
                mode = { "n", "v" },
                desc = "Format buffer",
            },
        },
        config = function()
            require("plugins.conform")
        end,
    },

    -- Completion (bổ sung đầy đủ cmp-buffer, cmp-path, cmp_luasnip + friendly-snippets cho Flutter/Java/Python)
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "saadparwaiz1/cmp_luasnip",
            {
                "L3MON4D3/LuaSnip",
                dependencies = { "rafamadriz/friendly-snippets" },
            },
            "onsails/lspkind.nvim",
        },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()
            require("plugins.lsp-kind")
            require("plugins.cmp")
        end,
    },

    -- Autopairs & Autotag
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = function()
            require("plugins.auto-pairs")
        end,
    },
    {
        "windwp/nvim-ts-autotag",
        event = "InsertEnter",
        config = function()
            require("nvim-ts-autotag").setup()
        end,
    },

    -- Treesitter (pin nhánh master ổn định dùng gcc biên dịch parser trên Windows)
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        event = { "BufReadPre", "BufNewFile" },
        cmd = { "TSInstall", "TSUpdate", "TSBufEnable", "TSBufDisable" },
        dependencies = {
            { "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" },
        },
        config = function()
            require("plugins.treesitter")
        end,
    },
    -- Dính tiêu đề hàm / class / Flutter Widget trên cùng khi cuộn file dài (giống Sticky Scroll VS Code)
    {
        "nvim-treesitter/nvim-treesitter-context",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            enable = true,
            max_lines = 3,
            trim_scope = "outer",
            mode = "cursor",
            on_attach = function(buf)
                return vim.b[buf].bigfile ~= true
            end,
        },
    },
    -- Nhảy siêu tốc tới bất kỳ vị trí nào trên màn hình (lazy-load theo phím, 0ms khởi động)
    {
        "folke/flash.nvim",
        keys = {
            {
                "s",
                mode = { "n", "x", "o" },
                function()
                    require("flash").jump()
                end,
                desc = "Flash Jump",
            },
            {
                "S",
                mode = { "n", "o" },
                function()
                    require("flash").treesitter()
                end,
                desc = "Flash Treesitter",
            },
            {
                "r",
                mode = "o",
                function()
                    require("flash").remote()
                end,
                desc = "Remote Flash",
            },
            {
                "R",
                mode = { "o", "x" },
                function()
                    require("flash").treesitter_search()
                end,
                desc = "Treesitter Search",
            },
        },
        opts = {},
    },

    -- Flutter / Dart (chỉ nạp khi mở file .dart)
    {
        "akinsho/flutter-tools.nvim",
        ft = "dart",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            require("plugins.flutter")
        end,
    },

    -- Java Spring Boot / Maven LSP (chỉ nạp khi mở file .java, tách workspace theo từng project)
    {
        "mfussenegger/nvim-jdtls",
        ft = "java",
        dependencies = {
            "williamboman/mason.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            require("plugins.jdtls")
        end,
    },

    -- Git (gitsigns + fugitive/mergetool lazy-load)
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("plugins.git")
        end,
    },
    {
        "tpope/vim-fugitive",
        cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "GBrowse" },
        dependencies = { "tpope/vim-rhubarb" },
    },
    {
        "samoshkin/vim-mergetool",
        cmd = { "MergetoolToggle", "MergetoolStart", "MergetoolStop" },
        keys = { { "<leader>mt", "<plug>(MergetoolToggle)", silent = true, desc = "Mergetool Toggle" } },
    },

    -- Debugging (chỉ nạp khi bấm phím debug)
    {
        "mfussenegger/nvim-dap",
        cmd = {
            "DapContinue",
            "DapToggleBreakpoint",
            "DapStepOver",
            "DapStepInto",
            "DapStepOut",
            "DapTerminate",
            "DapClearBreakpoint",
            "DapPause",
        },
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "jay-babu/mason-nvim-dap.nvim",
        },
        config = function()
            require("plugins.dap")
        end,
    },

    -- Indent guides (bật đường nổi bật khối đang đứng kiểu NvChad)
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("plugins.indent-blank-line")
        end,
    },

    -- Tô màu trực tiếp mã #hex / rgb / Tailwind / Flutter 0xFF... (chỉ chạy đúng loại file UI để tránh giật khi gõ Java/C++/Python)
    {
        "NvChad/nvim-colorizer.lua",
        ft = {
            "css",
            "scss",
            "html",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "vue",
            "svelte",
            "astro",
            "dart",
        },
        opts = {
            filetypes = {
                css = { tailwind = true },
                scss = { tailwind = true },
                html = { tailwind = true },
                javascript = { tailwind = true },
                javascriptreact = { tailwind = true },
                typescript = { tailwind = true },
                typescriptreact = { tailwind = true },
                vue = { tailwind = true },
                svelte = { tailwind = true },
                astro = { tailwind = true },
                -- Flutter dùng 0xFF... không cần quét bảng Tailwind khổng lồ trên mỗi phím gõ
                dart = { tailwind = false, AARRGGBB = true },
            },
            user_default_options = {
                RGB = true,
                RRGGBB = true,
                names = false,
                RRGGBBAA = true,
                AARRGGBB = true,
                rgb_fn = true,
                hsl_fn = true,
                tailwind = false,
                mode = "background",
            },
        },
    },

    -- Bọc / đổi / xóa nhanh dấu ngoặc & nháy (ys, cs, ds)
    {
        "kylechui/nvim-surround",
        version = "*",
        event = "VeryLazy",
        opts = {},
    },

    -- Terminal nổi 100% Lua (góc trên-phải, quản lý nhiều terminal song song)
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        event = "VeryLazy",
        config = function()
            require("plugins.toggleterm")
        end,
    },

    -- Khôi phục phiên làm việc (tự lưu/mở lại các buffer đang code dở theo từng thư mục dự án)
    {
        "folke/persistence.nvim",
        event = "BufReadPre",
        keys = {
            {
                "<leader>qs",
                function()
                    require("persistence").load()
                end,
                desc = "Restore Session (CWD)",
            },
            {
                "<leader>ql",
                function()
                    require("persistence").load({ last = true })
                end,
                desc = "Restore Last Session",
            },
            {
                "<leader>qd",
                function()
                    require("persistence").stop()
                end,
                desc = "Stop Saving Session",
            },
        },
        opts = {},
    },

    -- Tìm & thay thế hàng loạt toàn dự án (giống Ctrl+Shift+H của VS Code, dùng ripgrep)
    {
        "MagicDuck/grug-far.nvim",
        cmd = "GrugFar",
        keys = {
            {
                "<leader>sr",
                function()
                    require("grug-far").open({ transient = true })
                end,
                mode = "n",
                desc = "Search & Replace (Project)",
            },
            {
                "<leader>sr",
                function()
                    require("grug-far").with_visual_selection({ transient = true })
                end,
                mode = "v",
                desc = "Search & Replace (Selection)",
            },
            {
                "<leader>sf",
                function()
                    require("grug-far").open({ transient = true, prefills = { paths = vim.fn.expand("%") } })
                end,
                mode = "n",
                desc = "Search & Replace (Current File)",
            },
        },
        opts = {
            headerMaxWidth = 80,
        },
    },

    -- UI Notifications & Diagnostics
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },
        config = function()
            require("plugins.noice")
        end,
    },
    {
        "rachartier/tiny-inline-diagnostic.nvim",
        event = "LspAttach",
        config = function()
            require("plugins.tiny-inline-diagnostic")
        end,
    },

    -- Bảng gợi ý phím tắt (which-key), bảng lỗi tập trung (trouble) & theo dõi TODO đồ án
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("plugins.which-key")
        end,
    },
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        keys = {
            { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Problems (Workspace)" },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Problems (Buffer)" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix List" },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {},
    },
    {
        "folke/todo-comments.nvim",
        event = { "BufReadPre", "BufNewFile" },
        keys = {
            { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "Find TODOs" },
        },
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {},
    },

    -- Smooth cursor & scroll (đang tắt tạm thời; đổi enabled = true khi muốn bật lại hiệu ứng giống Neovide)
    {
        "sphamba/smear-cursor.nvim",
        enabled = false,
        event = "VeryLazy",
        cond = function()
            return not vim.g.neovide
        end,
        config = function()
            require("plugins.smear_cursor")
        end,
    },
    {
        "karb94/neoscroll.nvim",
        enabled = false,
        event = "VeryLazy",
        cond = function()
            return not vim.g.neovide
        end,
        config = function()
            require("plugins.neoscroll")
        end,
    },
}, {
    rocks = { enabled = false },
    checker = { enabled = false },
    change_detection = { notify = false },
    performance = {
        rtp = {
            disabled_plugins = {
                "gzip",
                "matchit",
                "matchparen",
                "netrwPlugin",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    },
})
