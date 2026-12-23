local wk = require("which-key")

wk.setup({
    preset = "modern",
    -- Bấm Space hiện menu chọn ngay lập tức (0ms); các tổ hợp thường như g / [ / ] đợi 200ms để không chớp khi gõ nhanh
    delay = function(ctx)
        if ctx.keys == " " or ctx.keys == "<leader>" then
            return 0
        end
        return 200
    end,
    win = {
        border = "rounded",
        padding = { 1, 2 },
        title = true,
        title_pos = "center",
    },
    layout = {
        spacing = 4,
        align = "center",
    },
    icons = {
        breadcrumb = "»",
        separator = "➜",
        group = "+ ",
        rules = {
            { pattern = "explorer", icon = " ", color = "yellow" },
            { pattern = "keymap", icon = " ", color = "purple" },
            { pattern = "problem", icon = " ", color = "red" },
            { pattern = "quickfix", icon = " ", color = "yellow" },
            { pattern = "merge", icon = " ", color = "orange" },
            { pattern = "rename", icon = " ", color = "cyan" },
            { pattern = "flutter", icon = " ", color = "cyan" },
            { pattern = "restart", icon = " ", color = "cyan" },
            { pattern = "java", icon = " ", color = "orange" },
            { pattern = "symbol", icon = " ", color = "purple" },
            { pattern = "^lsp", icon = " ", color = "azure" },
        },
    },
})

wk.add({
    { "<leader>b", group = "Buffers (Tabline)" },
    { "<leader>f", group = "Find / Flutter / Format", icon = { icon = " ", color = "green" } },
    { "<leader>g", group = "Git" },
    { "<leader>d", group = "Debug (DAP)" },
    { "<leader>t", group = "Terminal (ToggleTerm)" },
    { "<leader>x", group = "Problems (Trouble)" },
    { "<leader>j", group = "Java (JDTLS)" },
    { "<leader>l", group = "LSP / Diagnostics" },
    { "<leader>c", group = "Code Actions" },
    { "<leader>r", group = "Rename / LSP Restart" },
    { "<leader>s", group = "Search & Replace / LSP" },
    { "<leader>q", group = "Session" },
    { "<leader>m", group = "Merge Tool" },
    { "<leader>1", hidden = true },
    { "<leader>2", hidden = true },
    { "<leader>3", hidden = true },
    { "<leader>4", hidden = true },
    { "<leader>5", hidden = true },
    { "<leader>6", hidden = true },
    { "<leader>7", hidden = true },
    { "<leader>8", hidden = true },
    { "<leader>9", hidden = true },
    {
        "<leader>?",
        function()
            wk.show({ global = false })
        end,
        desc = "Buffer Keymaps (Local)",
    },
})
