local conform = require("conform")
local format_dir = vim.fn.stdpath("config") .. "/lua/config/format"

conform.setup({
    formatters_by_ft = {
        lua = { "stylua" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        svelte = { "prettier" },
        astro = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        dart = function(bufnr)
            -- Ưu tiên dartls LSP đang chạy sẵn trong RAM (~60ms) thay vì gọi CLI dart format (~1.000ms mỗi lần :w)
            if #vim.lsp.get_clients({ bufnr = bufnr, method = "textDocument/formatting" }) > 0 then
                return {}
            end
            return { "dart_format" }
        end,
        python = { "ruff_organize_imports", "ruff_format" },
        rust = { "rustfmt" },
        go = { "gofumpt", "gofmt", stop_after_first = true },
        php = { "php_cs_fixer" },
        cs = { "csharpier" },
        kotlin = { "ktlint" },
        zig = { "zigfmt" },
        sh = { "shfmt" },
        bash = { "shfmt" },
        sql = { "sql_formatter" },
    },
    formatters = {
        stylua = {
            prepend_args = {
                "--indent-type",
                "Spaces",
                "--indent-width",
                "4",
            },
        },
        clang_format = {
            prepend_args = {
                "--style=file:" .. format_dir .. "/.clang-format",
            },
        },
        prettier = {
            prepend_args = {
                "--config",
                format_dir .. "/.prettierrc",
            },
        },
        ruff_format = {
            prepend_args = {
                "--config",
                "indent-width = 4",
                "--config",
                "format.indent-style = 'space'",
            },
        },
        shfmt = {
            prepend_args = { "-i", "4" },
        },
        sql_formatter = {
            prepend_args = { "-c", '{"tabWidth":4}' },
        },
    },
    -- Tắt popup lỗi dài khi lưu code đang gõ dở (xem chi tiết qua :ConformInfo nếu cần)
    notify_on_error = false,
    notify_no_formatters = false,
    -- Format bất đồng bộ ngay sau khi lưu (tự bỏ qua file nặng BigFileGuard / buffer đặc biệt để không bao giờ treo)
    format_after_save = function(bufnr)
        if vim.b[bufnr].bigfile or vim.bo[bufnr].buftype ~= "" then
            return
        end
        return {
            lsp_format = "fallback",
            timeout_ms = 5000,
        }
    end,
})
