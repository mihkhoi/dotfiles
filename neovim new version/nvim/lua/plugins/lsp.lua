-- Thiết lập mức độ ghi log WARN để tránh phình tệp lsp.log và nghẽn I/O
if vim.lsp.log and vim.lsp.log.set_level then
	vim.lsp.log.set_level(vim.log.levels.WARN)
else
	vim.lsp.set_log_level("WARN")
end

-- Gắn keymap chung cho mọi LSP (bao gồm cả dartls & jdtls) qua LspAttach
local lsp_attach_group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
	group = lsp_attach_group,
	callback = function(args)
		local bufnr = args.buf
		vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
		local opts = { noremap = true, silent = true, buffer = bufnr }

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to Definition" }))
		vim.keymap.set("n", "H", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover Docs" }))
		vim.keymap.set(
			"n",
			"gi",
			vim.lsp.buf.implementation,
			vim.tbl_extend("force", opts, { desc = "Go to Implementation" })
		)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename Symbol" }))
		vim.keymap.set(
			"n",
			"<leader>ca",
			vim.lsp.buf.code_action,
			vim.tbl_extend("force", opts, { desc = "Code Action" })
		)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "References" }))
		vim.keymap.set(
			"n",
			"<leader>ld",
			vim.diagnostic.open_float,
			vim.tbl_extend("force", opts, { desc = "Line Diagnostics" })
		)
		vim.keymap.set("n", "[d", function()
			vim.diagnostic.jump({ count = -1, float = true })
		end, vim.tbl_extend("force", opts, { desc = "Prev Diagnostic" }))
		vim.keymap.set("n", "]d", function()
			vim.diagnostic.jump({ count = 1, float = true })
		end, vim.tbl_extend("force", opts, { desc = "Next Diagnostic" }))
		vim.keymap.set(
			"n",
			"<leader>lq",
			vim.diagnostic.setloclist,
			vim.tbl_extend("force", opts, { desc = "Diagnostics Loclist" })
		)
		vim.keymap.set({ "n", "v" }, "<leader>f", function()
			local ok, conform = pcall(require, "conform")
			if ok then
				conform.format({ bufnr = bufnr, async = true, lsp_format = "fallback", timeout_ms = 5000 })
			else
				vim.lsp.buf.format({ bufnr = bufnr, async = true, timeout_ms = 5000 })
			end
		end, vim.tbl_extend("force", opts, { desc = "Format Buffer" }))
	end,
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Thiết lập mặc định cho toàn bộ LSP: debounce 150ms giảm tải CPU & tránh timeout khi gõ nhanh
vim.lsp.config("*", {
	capabilities = capabilities,
	flags = {
		debounce_text_changes = 150,
	},
})

-- Cấu hình riêng cho lua_ls (tắt checkThirdParty & telemetry để không đơ khi mở project lớn)
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			workspace = { checkThirdParty = false },
			telemetry = { enable = false },
		},
	},
})

-- Cấu hình đa nền tảng cho clangd: ưu tiên clangd đi cùng g++ (MinGW) để nhận chuẩn <bits/stdc++.h>, fallback về Mason/PATH
local gpp_bin = vim.fn.exepath("g++")
local clangd_bin = ""
local clangd_init_options = nil

if vim.fn.has("win32") == 1 and gpp_bin ~= "" then
	local gpp_dir = vim.fn.fnamemodify(gpp_bin, ":h")
	local sibling_clangd = vim.fs.joinpath(gpp_dir, "clangd.exe")
	if vim.fn.executable(sibling_clangd) == 1 then
		clangd_bin = sibling_clangd
	else
		-- Nếu chỉ có clangd từ Mason (target MSVC) đi với MinGW/Scoop g++, ép target MinGW + sysroot để tìm đúng header GCC
		local mingw_root = vim.fn.fnamemodify(gpp_dir, ":h"):gsub("\\", "/")
		clangd_init_options = {
			fallbackFlags = { "--target=x86_64-w64-mingw32", "--sysroot=" .. mingw_root },
		}
	end
end

if clangd_bin == "" then
	clangd_bin = vim.fn.exepath("clangd")
	if clangd_bin == "" then
		clangd_bin = "clangd"
	end
end

local clangd_cmd = {
	clangd_bin,
	"--background-index",
	"--clang-tidy",
	"--completion-style=detailed",
	"--header-insertion=iwyu",
	"--pch-storage=memory",
	"-j=4",
	"--log=error",
}
if gpp_bin ~= "" then
	table.insert(clangd_cmd, "--query-driver=" .. gpp_bin:gsub("\\", "/"))
end

vim.lsp.config("clangd", {
	cmd = clangd_cmd,
	init_options = clangd_init_options,
})

-- Cấu hình riêng cho yamlls (hỗ trợ docker-compose.yml & Spring application.yml)
vim.lsp.config("yamlls", {
	settings = {
		yaml = {
			keyOrdering = false,
			schemaStore = { enable = true },
		},
	},
})

-- Đầy đủ các ngôn ngữ (Java dùng nvim-jdtls riêng, Dart/Flutter dùng flutter-tools riêng)
local enabled_servers = {
	"lua_ls",
	"ts_ls",
	"cssls",
	"html",
	"tailwindcss",
	"pyright",
	"yamlls",
	"jsonls",
	"dockerls",
	"marksman",
}
if vim.fn.executable(clangd_bin) == 1 then
	table.insert(enabled_servers, "clangd")
end

vim.lsp.enable(enabled_servers)
