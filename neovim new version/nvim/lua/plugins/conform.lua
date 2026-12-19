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
		css = { "prettier" },
		scss = { "prettier" },
		html = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		dart = { "dart_format" },
		python = { "ruff_organize_imports", "ruff_format" },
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
	},
	-- Format bất đồng bộ ngay sau khi lưu: :w phản hồi tức thì, không bao giờ timeout hay đơ UI
	format_after_save = {
		lsp_format = "fallback",
		timeout_ms = 5000,
	},
})
