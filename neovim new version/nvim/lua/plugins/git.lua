-- Git Mergetool
vim.g.mergetool_layout = "mr"
vim.g.mergetool_prefer_revision = "local"

-- Gitsigns (Lua — nhẹ, mượt, kèm phím tắt nhảy & xem nhanh diff trong dự án)
require("gitsigns").setup({
    signs = {
        add = { text = "✚" },
        change = { text = "✹" },
        delete = { text = "✖" },
        topdelete = { text = "✖" },
        changedelete = { text = "✹" },
    },
    signcolumn = true,
    current_line_blame = false,
    preview_config = {
        border = "rounded",
    },
    on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
        end
        map("n", "]h", function()
            gs.nav_hunk("next")
        end, "Next Git Hunk")
        map("n", "[h", function()
            gs.nav_hunk("prev")
        end, "Prev Git Hunk")
        map("n", "<leader>gp", gs.preview_hunk, "Git Preview Hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Git Reset Hunk")
        map("n", "<leader>gb", gs.toggle_current_line_blame, "Git Blame Line")
    end,
})
