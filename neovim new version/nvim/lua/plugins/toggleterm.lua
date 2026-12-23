local toggleterm = require("toggleterm")
local Terminal = require("toggleterm.terminal").Terminal

local shell = vim.o.shell
if vim.fn.has("win32") == 1 then
    shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell"
end

-- Khung terminal nổi góc trên-phải (70% ngang x 70% dọc), viền bo tròn đồng bộ Dracula
local function float_window_opts()
    local width = math.floor(vim.o.columns * 0.7)
    local height = math.floor(vim.o.lines * 0.7)
    return {
        border = "rounded",
        width = width,
        height = height,
        row = 1,
        col = math.max(1, vim.o.columns - width - 2),
        title_pos = "center",
    }
end

toggleterm.setup({
    shell = shell,
    direction = "float",
    start_in_insert = true,
    persist_mode = false,
    float_opts = float_window_opts(),
    highlights = {
        NormalFloat = { link = "NormalFloat" },
        FloatBorder = { link = "FloatBorder" },
    },
})

-- Quản lý nhiều cửa sổ terminal nổi (<Space>tt/to/tk/tn/tp)
local terms = {}
local current_idx = 0
local next_id = 1

local function prune_dead()
    for i = #terms, 1, -1 do
        if not terms[i] then
            table.remove(terms, i)
        end
    end
    if current_idx > #terms then
        current_idx = #terms
    end
end

local function create_terminal()
    local id = next_id
    next_id = next_id + 1
    local term = Terminal:new({
        count = id,
        direction = "float",
        display_name = " Terminal " .. id .. " ",
        float_opts = float_window_opts(),
        hidden = true,
    })
    table.insert(terms, term)
    current_idx = #terms
    return term
end

local function toggle_current()
    prune_dead()
    if #terms == 0 then
        create_terminal():open()
        return
    end
    terms[current_idx]:toggle()
end

local function new_terminal()
    prune_dead()
    if current_idx > 0 and terms[current_idx] and terms[current_idx]:is_open() then
        terms[current_idx]:close()
    end
    create_terminal():open()
end

local function kill_current()
    prune_dead()
    if current_idx == 0 or not terms[current_idx] then
        return
    end
    local term = table.remove(terms, current_idx)
    pcall(function()
        term:shutdown()
    end)
    if #terms == 0 then
        current_idx = 0
    else
        current_idx = math.max(1, current_idx - 1)
        terms[current_idx]:open()
    end
end

local function cycle_terminal(step)
    prune_dead()
    if #terms <= 1 then
        if #terms == 1 and not terms[1]:is_open() then
            terms[1]:open()
        end
        return
    end
    if terms[current_idx]:is_open() then
        terms[current_idx]:close()
    end
    current_idx = ((current_idx - 1 + step) % #terms) + 1
    terms[current_idx]:open()
end

local git_log_term = Terminal:new({
    cmd = "git log --oneline --graph --decorate -30",
    direction = "float",
    display_name = " Git Log ",
    close_on_exit = false,
    float_opts = {
        border = "rounded",
        width = function()
            return math.floor(vim.o.columns * 0.75)
        end,
        height = function()
            return math.floor(vim.o.lines * 0.8)
        end,
        title_pos = "center",
    },
})

local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

-- Phím tắt Normal mode (tránh map <Space>... trong Terminal mode để gõ dấu cách trong PowerShell không bị trễ)
map("n", "<leader>tt", toggle_current, "Toggle Terminal")
map("n", "<leader>to", new_terminal, "New Terminal")
map("n", "<leader>tk", kill_current, "Kill Terminal")
map("n", "<leader>tn", function()
    cycle_terminal(1)
end, "Next Terminal")
map("n", "<leader>tp", function()
    cycle_terminal(-1)
end, "Prev Terminal")
map("n", "<leader>tf", "<C-w><Left>", "Focus Left Window")
map("n", "<leader>gl", function()
    git_log_term:toggle()
end, "Git Log (Terminal)")

-- Phím bật/tắt nhanh ngay cả khi đang gõ trong Terminal (không cần bấm <Esc> trước)
map({ "n", "t" }, "<C-\\>", toggle_current, "Toggle Terminal (Quick)")
