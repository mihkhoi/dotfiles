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

-- Buffer & Redo (kèm quản lý tab buffer kiểu NvChad)
map("n", "<S-w>", "<cmd>bd<CR>", "Close Buffer")
map("n", "<S-Tab>", "<cmd>bn<CR>", "Next Buffer")
map("n", "<S-u>", "<cmd>redo<CR>", "Redo")
map("n", "<leader>bd", "<cmd>bd<CR>", "Close Buffer")
map("n", "<leader>bn", "<cmd>bn<CR>", "Next Buffer")
map("n", "<leader>bp", "<cmd>bp<CR>", "Prev Buffer")
map("n", "<leader>bo", "<cmd>%bd|e#|bd#<CR>", "Close Other Buffers")
for i = 1, 9 do
	map("n", "<leader>" .. i, "<cmd>LualineBuffersJump " .. i .. "<CR>", "Jump to Buffer " .. i)
end

-- Cây thư mục
map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", "Toggle NvimTree")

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
