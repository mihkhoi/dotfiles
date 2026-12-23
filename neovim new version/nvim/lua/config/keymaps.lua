local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { noremap = true, silent = true, desc = desc })
end

-- Ngăn phím Space dịch con trỏ trước khi nhận <leader>
map({ "n", "v" }, "<Space>", "<Nop>")

-- Chuyển nhanh giữa các cửa sổ split (NvimTree <-> Code)
map("n", "<C-h>", "<C-w>h", "Focus Left Window")
map("n", "<C-j>", "<C-w>j", "Focus Lower Window")
map("n", "<C-k>", "<C-w>k", "Focus Upper Window")
map("n", "<C-l>", "<C-w>l", "Focus Right Window")

-- Chỉnh kích thước cửa sổ
map("n", "<M-Right>", "<cmd>vertical resize +1<CR>", "Widen Split")
map("n", "<M-Left>", "<cmd>vertical resize -1<CR>", "Narrow Split")
map("n", "<M-Down>", "<cmd>resize +1<CR>", "Increase Split Height")
map("n", "<M-Up>", "<cmd>resize -1<CR>", "Decrease Split Height")

-- Đẩy dòng / khối code lên xuống nhanh (không đụng Alt+Mũi tên resize)
map("n", "<M-j>", "<cmd>m .+1<CR>==", "Move Line Down")
map("n", "<M-k>", "<cmd>m .-2<CR>==", "Move Line Up")
map("v", "<M-j>", ":m '>+1<CR>gv=gv", "Move Selection Down")
map("v", "<M-k>", ":m '<-2<CR>gv=gv", "Move Selection Up")

-- Tìm kiếm & xóa highlight
map("v", "//", [[y/\V<C-R>=escape(@",'/\')<CR><CR>]], "Search Selected Text")
map("n", "<Esc>", "<cmd>noh<CR>", "Clear Search Highlight")

-- Đóng tab buffer hiện tại không làm sập cửa sổ split (như NvimTree):
-- lùi về tab gần nhất bên trái (hoặc tab kế tiếp nếu đang ở tab đầu), hết tab thì tạo [No Name]
local function close_current_buffer()
    local cur = vim.api.nvim_get_current_buf()
    if not vim.bo[cur].buflisted or vim.bo[cur].buftype == "quickfix" then
        return
    end
    if vim.bo[cur].buftype == "terminal" then
        vim.notify("Dùng exit hoặc :bd! để đóng buffer terminal", vim.log.levels.WARN)
        return
    end
    if vim.bo[cur].modified then
        vim.notify(
            "Buffer có thay đổi chưa lưu (:w để lưu hoặc :bd! để đóng bắt buộc)",
            vim.log.levels.WARN
        )
        return
    end

    local listed = {}
    local cur_idx
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted and vim.bo[buf].buftype ~= "quickfix" then
            listed[#listed + 1] = buf
            if buf == cur then
                cur_idx = #listed
            end
        end
    end

    -- Đã ở sẵn 1 tab [No Name] trống duy nhất thì giữ nguyên
    if #listed == 1 and vim.api.nvim_buf_get_name(cur) == "" then
        local lines = vim.api.nvim_buf_get_lines(cur, 0, 2, false)
        if #lines <= 1 and (lines[1] or "") == "" then
            return
        end
    end

    local target = (cur_idx and listed[cur_idx - 1]) or (cur_idx and listed[cur_idx + 1])
    if not target then
        target = vim.api.nvim_create_buf(true, false)
    end

    for _, win in ipairs(vim.api.nvim_list_wins()) do
        if vim.api.nvim_win_get_buf(win) == cur then
            vim.api.nvim_win_set_buf(win, target)
        end
    end

    if vim.api.nvim_buf_is_valid(cur) then
        pcall(vim.api.nvim_buf_delete, cur, { force = false })
    end
end

-- Buffer & Redo (kèm quản lý tab buffer kiểu NvChad)
map("n", "<S-w>", close_current_buffer, "Close Buffer")
map("n", "<S-Tab>", "<cmd>bn<CR>", "Next Buffer")
map("n", "<S-u>", "<cmd>redo<CR>", "Redo")
map("n", "<leader>bd", close_current_buffer, "Close Buffer")
map("n", "<leader>bn", "<cmd>bn<CR>", "Next Buffer")
map("n", "<leader>bp", "<cmd>bp<CR>", "Prev Buffer")
map("n", "<leader>bo", "<cmd>%bd|e#|bd#<CR>", "Close Other Buffers")
for i = 1, 9 do
    map("n", "<leader>" .. i, "<cmd>LualineBuffersJump " .. i .. "<CR>", "Jump to Buffer " .. i)
end

-- LSP
map("n", "<leader>rr", "<cmd>LspRestart<CR>", "LSP Restart")
map("n", "<leader>ss", "<cmd>LspStart<CR>", "LSP Start")

-- Debug (DAP)
map("n", "<leader>dc", "<cmd>DapContinue<CR>", "Debug: Continue")
map("n", "<leader>db", "<cmd>DapToggleBreakpoint<CR>", "Debug: Toggle Breakpoint")
map("n", "<leader>dn", "<cmd>DapStepOver<CR>", "Debug: Step Over")
map("n", "<leader>di", "<cmd>DapStepInto<CR>", "Debug: Step Into")
map("n", "<leader>do", "<cmd>DapStepOut<CR>", "Debug: Step Out")
map("n", "<leader>dq", "<cmd>DapTerminate<CR>", "Debug: Terminate")
map("n", "<leader>dl", "<cmd>DapClearBreakpoint<CR>", "Debug: Clear Breakpoints")
map("n", "<leader>dp", "<cmd>DapPause<CR>", "Debug: Pause")

-- Lịch sử thông báo (Noice)
map("n", "<leader>h", "<cmd>NoiceHistory<CR>", "Notification History")

-- Terminal: thoát về Normal mode bằng <Esc>
map("t", "<Esc>", "<C-\\><C-n>", "Exit Terminal Mode")

-- Biên dịch & chạy nhanh file hiện tại
map("n", "<A-1>", "<cmd>CompileAndRunCodeOut<CR>", "Run Code (External)")
map("n", "<A-2>", "<cmd>CompileAndRunCodeIn<CR>", "Run Code (Terminal)")
