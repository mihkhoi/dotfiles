local opt = vim.opt
local g = vim.g
local api = vim.api

-- Environment: tắt netrw cho nvim-tree, tắt provider Perl/Ruby không dùng và thêm mason/bin vào PATH đa nền tảng
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1
g.loaded_perl_provider = 0
g.loaded_ruby_provider = 0
g.have_nerd_font = true

local is_win = vim.fn.has("win32") == 1
local path_sep = is_win and ";" or ":"
local mason_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin")
if not vim.env.PATH:find(mason_bin, 1, true) then
    vim.env.PATH = mason_bin .. path_sep .. vim.env.PATH
end

-- Editor
opt.mouse = "a"
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.clipboard = is_win and "unnamed" or "unnamedplus"

-- UI
opt.termguicolors = true
opt.number = true
opt.relativenumber = false
opt.signcolumn = "number"
opt.splitright = true
opt.cursorline = true
opt.cursorlineopt = "number"
opt.guifont = "JetBrainsMono Nerd Font:13"

-- Folding & Performance
opt.foldmethod = "indent"
opt.foldnestmax = 1
opt.foldlevelstart = 99
opt.foldenable = false
opt.synmaxcol = 200
opt.lazyredraw = false
opt.updatetime = 250
opt.timeoutlen = 400

-- Autocmds
local core_group = api.nvim_create_augroup("UserCoreAutocmds", { clear = true })

-- Tự nạp lại file khi bị sửa bên ngoài (chỉ kiểm tra khi đổi cửa sổ/buffer)
api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
    group = core_group,
    callback = function()
        if not api.nvim_get_mode().mode:match("[c!r?t]") and vim.fn.getcmdwintype() == "" then
            vim.cmd("checktime")
        end
    end,
})

api.nvim_create_autocmd("FileChangedShellPost", {
    group = core_group,
    callback = function()
        api.nvim_echo({ { "File changed on disk. Buffer reloaded.", "WarningMsg" } }, false, {})
    end,
})

-- Mở rộng highlight cho onedark nếu người dùng chuyển sang theme onedark
api.nvim_create_autocmd("ColorScheme", {
    group = core_group,
    callback = function()
        if g.colors_name == "onedark" and vim.fn.exists("*onedark#extend_highlight") == 1 then
            vim.fn["onedark#extend_highlight"]("Comment", { fg = { gui = "#728083" } })
            vim.fn["onedark#extend_highlight"]("LineNr", { fg = { gui = "#728083" } })
        end
    end,
})

-- Không tự chèn ký tự comment khi xuống dòng và thống nhất thụt lề 4 khoảng trắng cho mọi ngôn ngữ
api.nvim_create_autocmd("FileType", {
    group = core_group,
    callback = function(args)
        vim.opt_local.formatoptions:remove({ "c", "r", "o" })
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        if not vim.tbl_contains({ "make", "go" }, vim.bo[args.buf].filetype) then
            vim.opt_local.expandtab = true
        end
    end,
})

-- Nháy sáng nhẹ vùng vừa copy (yank) để dễ nhận biết
api.nvim_create_autocmd("TextYankPost", {
    group = core_group,
    callback = function()
        local on_yank = (vim.hl and vim.hl.on_yank) or (vim.highlight and vim.highlight.on_yank)
        if on_yank then
            on_yank({ timeout = 150 })
        end
    end,
})

-- Nhớ vị trí con trỏ lần mở trước khi mở lại file cũ
api.nvim_create_autocmd("BufReadPost", {
    group = core_group,
    callback = function(args)
        if vim.tbl_contains({ "gitcommit", "gitrebase" }, vim.bo[args.buf].filetype) then
            return
        end
        local mark = api.nvim_buf_get_mark(args.buf, '"')
        local lcount = api.nvim_buf_line_count(args.buf)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- Bảo vệ mượt máy khi mở file quá lớn (> 1.5 MB như bundle JS, log, dump SQL)
api.nvim_create_autocmd("BufReadPre", {
    group = core_group,
    callback = function(args)
        local ok, stat = pcall(vim.uv.fs_stat, args.match)
        if ok and stat and stat.size > 1.5 * 1024 * 1024 then
            vim.b[args.buf].bigfile = true
            vim.opt_local.foldmethod = "manual"
            vim.opt_local.swapfile = false
            vim.opt_local.undofile = false
            vim.opt_local.syntax = "OFF"
            vim.schedule(function()
                if api.nvim_buf_is_valid(args.buf) then
                    pcall(vim.treesitter.stop, args.buf)
                end
            end)
        end
    end,
})

-- Diagnostics (tắt virtual_text mặc định để không trùng với tiny-inline-diagnostic)
vim.diagnostic.config({
    virtual_text = false,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.HINT] = "",
            [vim.diagnostic.severity.INFO] = "",
        },
    },
})
