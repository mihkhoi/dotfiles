vim.o.showmode = false

local severity = vim.diagnostic.severity

local function workspace_problems_count()
    local counts = vim.diagnostic.count()
    local errs = counts[severity.ERROR] or 0
    local warns = counts[severity.WARN] or 0
    local total = errs + warns + (counts[severity.INFO] or 0) + (counts[severity.HINT] or 0)
    return errs, warns, total
end

-- Lấy thống kê git diff trực tiếp từ gitsigns trong RAM thay vì gọi thêm tiến trình git.exe mỗi lần :w
local function gitsigns_diff()
    local gitsigns = vim.b.gitsigns_status_dict
    if gitsigns then
        return {
            added = gitsigns.added,
            modified = gitsigns.changed,
            removed = gitsigns.removed,
        }
    end
end

require("lualine").setup({
    options = {
        theme = "dracula",
        globalstatus = true,
        refresh = {
            statusline = 150,
            tabline = 300,
        },
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = {
            statusline = { "alpha" },
            winbar = {},
        },
    },
    sections = {
        lualine_a = { "mode" },
        lualine_b = {
            {
                "branch",
                separator = "",
                padding = { left = 1, right = 0 },
                fmt = function(str)
                    if str == "" then
                        return ""
                    end
                    return str .. "⚡"
                end,
            },
            {
                "diff",
                source = gitsigns_diff,
                symbols = {
                    added = " ",
                    modified = " ",
                    removed = " ",
                },
            },
        },
        lualine_c = {
            { "filename", path = 1 },
        },
        lualine_x = {
            { "filetype" },
            {
                "diagnostics",
                sources = { "nvim_diagnostic" },
                sections = { "error", "warn" },
                always_visible = true,
                separator = "",
                symbols = { error = " ", warn = " " },
                diagnostics_color = {
                    error = { fg = "#ff5555" },
                    warn = { fg = "#f1fa8c" },
                },
                on_click = function(_, button)
                    if button == "l" then
                        vim.cmd("Trouble diagnostics toggle filter.buf=0")
                    end
                end,
            },
            {
                function()
                    local _, _, total = workspace_problems_count()
                    return string.format(" Problems (%d)", total)
                end,
                color = function()
                    local errs, warns, total = workspace_problems_count()
                    if errs > 0 then
                        return { fg = "#ff5555", gui = "bold" }
                    elseif warns > 0 then
                        return { fg = "#f1fa8c", gui = "bold" }
                    elseif total > 0 then
                        return { fg = "#8be9fd" }
                    end
                    return { fg = "#50fa7b" }
                end,
                on_click = function(_, button)
                    if button == "l" then
                        vim.cmd("Trouble diagnostics toggle")
                    end
                end,
            },
            {
                "encoding",
                color = { fg = "#bcc4de" },
                separator = "",
                padding = { left = 1, right = 0 },
            },
            {
                "fileformat",
                color = { fg = "#bcc4de" },
                padding = { left = 1, right = 1 },
            },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
    },
    tabline = {
        lualine_a = {
            {
                "buffers",
                show_filename_only = true,
                hide_filename_extension = false,
                show_modified_status = true,
                mode = 2, -- Hiện số thứ tự + tên file giống Tabufline NvChad (nhảy nhanh bằng <Space>1..9)
                symbols = {
                    modified = " ●",
                    alternate_file = "",
                    directory = "",
                },
            },
        },
        lualine_z = { "tabs" },
    },
})
