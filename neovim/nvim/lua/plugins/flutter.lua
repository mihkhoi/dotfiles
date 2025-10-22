-- lua/config/flutter.lua

local status_ok, flutter_tools = pcall(require, "flutter-tools")
if not status_ok then
	return
end

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- hàm format an toàn
local function lsp_format(bufnr)
	bufnr = bufnr or 0
	if vim.lsp.buf.format then
		vim.lsp.buf.format({ async = false, bufnr = bufnr })
	else
		vim.lsp.buf.formatting()
	end
end

local on_attach = function(client, bufnr)
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- keymap Flutter tiện dụng
	vim.keymap.set("n", "<leader>fr", "<cmd>FlutterRun<CR>", opts)
	vim.keymap.set("n", "<leader>fh", "<cmd>FlutterHotReload<CR>", opts)
	vim.keymap.set("n", "<leader>fR", "<cmd>FlutterHotRestart<CR>", opts)
	vim.keymap.set("n", "<leader>fd", "<cmd>FlutterDevices<CR>", opts)

	-- đảm bảo bật capability format
	if client.server_capabilities then
		client.server_capabilities.documentFormattingProvider = true
		client.server_capabilities.documentRangeFormattingProvider = true
	end

	-- map thủ công khi cần
	vim.keymap.set({ "n", "v" }, "<leader>ff", function()
		lsp_format(bufnr)
	end, { buffer = bufnr, desc = "Format Dart/Flutter" })

	-- TỰ ĐỘNG FORMAT TRƯỚC KHI LƯU (:w)
	vim.api.nvim_create_autocmd("BufWritePre", {
		buffer = bufnr,
		callback = function()
			if vim.bo[bufnr].filetype == "dart" then
				lsp_format(bufnr)
			end
		end,
		desc = "Auto format Dart on save",
	})
end

flutter_tools.setup({
	lsp = {
		on_attach = on_attach,
		capabilities = capabilities,
	},
})
