-- Neovide đã có hiệu ứng con trỏ GPU sẵn, tránh chạy trùng gây lag
if vim.g.neovide then
    return
end

local ok, smear_cursor = pcall(require, "smear_cursor")
if not ok then
    return
end

smear_cursor.setup({
    smear_between_buffers = true,
    smear_between_neighbor_lines = true,
    scroll_buffer_space = true,
    smear_insert_mode = false,
    time_interval = 16,
    stiffness = 0.78,
    trailing_stiffness = 0.58,
    damping = 0.95,
    distance_stop_animating = 0.35,
    matrix_pixel_threshold = 0.55,
    max_length = 18,
    max_length_insert_mode = 1,
    legacy_computing_symbols_support = false,
    particles_enabled = false,
})
