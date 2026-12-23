local status_ok, flutter_tools = pcall(require, "flutter-tools")
if not status_ok then
    return
end

-- Không khởi chạy flutter-tools nếu máy chưa cài Flutter/Dart SDK để tránh popup lỗi khi mở file .dart
if vim.fn.executable("flutter") == 0 and vim.fn.executable("dart") == 0 then
    return
end

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Tự động tìm Flutter SDK & Pub Cache đa nền tảng để loại trừ khỏi dartls (giảm RAM/CPU)
local excluded = {}
local flutter_exe = vim.fn.exepath("flutter")
if flutter_exe ~= "" then
    local sdk_packages = vim.fs.normalize(vim.fn.fnamemodify(flutter_exe, ":h:h") .. "/packages")
    if vim.uv.fs_stat(sdk_packages) then
        table.insert(excluded, sdk_packages)
    end
end
for _, pub_dir in ipairs({
    vim.env.PUB_CACHE,
    vim.env.LOCALAPPDATA and (vim.env.LOCALAPPDATA .. "/Pub/Cache") or nil,
    vim.env.HOME and (vim.env.HOME .. "/.pub-cache") or nil,
}) do
    if pub_dir and vim.uv.fs_stat(pub_dir) then
        table.insert(excluded, vim.fs.normalize(pub_dir))
    end
end

local on_attach = function(_, bufnr)
    local opts = { noremap = true, silent = true, buffer = bufnr }

    -- Keymap Flutter tiện dụng (format tự động & <leader>f do conform.nvim xử lý bất đồng bộ)
    vim.keymap.set("n", "<leader>fr", "<cmd>FlutterRun<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Run" }))
    vim.keymap.set(
        "n",
        "<leader>fH",
        "<cmd>FlutterHotReload<CR>",
        vim.tbl_extend("force", opts, { desc = "Flutter Hot Reload" })
    )
    vim.keymap.set(
        "n",
        "<leader>fR",
        "<cmd>FlutterHotRestart<CR>",
        vim.tbl_extend("force", opts, { desc = "Flutter Hot Restart" })
    )
    vim.keymap.set(
        "n",
        "<leader>fd",
        "<cmd>FlutterDevices<CR>",
        vim.tbl_extend("force", opts, { desc = "Flutter Devices" })
    )
    vim.keymap.set(
        "n",
        "<leader>fo",
        "<cmd>FlutterOutlineToggle<CR>",
        vim.tbl_extend("force", opts, { desc = "Flutter Outline" })
    )
    vim.keymap.set(
        "n",
        "<leader>fl",
        "<cmd>FlutterLogToggle<CR>",
        vim.tbl_extend("force", opts, { desc = "Flutter Dev Log" })
    )
    vim.keymap.set("n", "<leader>fq", "<cmd>FlutterQuit<CR>", vim.tbl_extend("force", opts, { desc = "Flutter Quit" }))
end

flutter_tools.setup({
    widget_guides = {
        enabled = true,
    },
    closing_tags = {
        enabled = true,
        prefix = " // ",
    },
    dev_log = {
        enabled = true,
        open_cmd = "botright 10split",
    },
    lsp = {
        on_attach = on_attach,
        capabilities = capabilities,
        flags = {
            debounce_text_changes = 150,
        },
        settings = {
            showTodos = true,
            completeFunctionCalls = true,
            updateImportsOnRename = true,
            analysisExcludedFolders = excluded,
        },
    },
})
