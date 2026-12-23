require("mason").setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
        },
        keymaps = {
            toggle_package_expand = "<CR>",
            install_package = "i",
            update_package = "u",
            check_package_version = "c",
            update_all_packages = "U",
            check_outdated_packages = "C",
            uninstall_package = "X",
            cancel_installation = "<C-c>",
            apply_language_filter = "<C-f>",
        },
    },
})

-- Tắt automatic_enable để lsp.lua & nvim-jdtls toàn quyền quản lý, tránh trùng server
require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "pyright",
        "yamlls",
        "jsonls",
        "dockerls",
        "marksman",
        "bashls",
    },
    automatic_enable = false,
})

-- Danh sách công cụ lõi (tự cài nền trên mọi máy sau 3s, không cần thêm SDK ngoài)
local tools = {
    -- LSP bổ sung
    "clangd",
    -- Formatters & Linters
    "stylua",
    "prettier",
    "clang-format",
    "ruff",
    "shfmt",
    "sql-formatter",
    -- Debugger (C/C++/Rust)
    "codelldb",
}

-- Tự động phát hiện SDK ngôn ngữ hiện hành đang cài trên máy để cài LSP/Formatter tương ứng (không gây lỗi nếu máy chưa cài SDK đó)
local sdk_tools = {
    { sdk = "java", tools = { "jdtls" } },
    { sdk = "cargo", tools = { "rust-analyzer" } },
    { sdk = "go", tools = { "gopls", "gofumpt" } },
    { sdk = "php", tools = { "intelephense", "php-cs-fixer" } },
    { sdk = "dotnet", tools = { "omnisharp", "csharpier" } },
    { sdk = "kotlinc", tools = { "kotlin-language-server", "ktlint" } },
    { sdk = "ruby", tools = { "ruby-lsp" } },
    { sdk = "zig", tools = { "zls" } },
}
for _, pack in ipairs(sdk_tools) do
    if vim.fn.executable(pack.sdk) == 1 then
        vim.list_extend(tools, pack.tools)
    end
end

require("mason-tool-installer").setup({
    ensure_installed = tools,
    auto_update = false,
    run_on_start = true,
    start_delay = 3000,
})
