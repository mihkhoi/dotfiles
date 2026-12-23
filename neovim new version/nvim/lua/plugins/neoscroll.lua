-- Neovide đã có cuộn mượt GPU sẵn, tránh xung đột khi mở bằng Neovide
if vim.g.neovide then
    return
end

local ok, neoscroll = pcall(require, "neoscroll")
if not ok then
    return
end

neoscroll.setup({
    mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-y>", "<C-e>", "zt", "zz", "zb" },
    hide_cursor = true, -- Tạm ẩn con trỏ khi cuộn để tạo hiệu ứng lướt mượt
    stop_eof = true,
    respect_scrolloff = false,
    cursor_scrolls_alone = true,
    easing_function = "quadratic", -- Gia tốc lướt êm ái
    pre_hook = nil,
    post_hook = nil,
})
