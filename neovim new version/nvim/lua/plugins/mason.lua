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
	},
	automatic_enable = false,
})

-- Tự động cài đủ formatter, Java/C++ LSP & debugger khi clone cấu hình sang máy mới (chạy nền sau 3s, không làm chậm lúc mở)
require("mason-tool-installer").setup({
	ensure_installed = {
		-- LSP bổ sung (quản lý riêng hoặc đa nền tảng)
		"jdtls",
		"clangd",
		-- Formatters & Linters
		"stylua",
		"prettier",
		"clang-format",
		"ruff",
		-- Debugger (C/C++/Rust)
		"codelldb",
	},
	auto_update = false,
	run_on_start = true,
	start_delay = 3000,
})
