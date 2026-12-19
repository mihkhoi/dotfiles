if vim.fn.has("win32") == 1 then
	require("nvim-treesitter.install").compilers = { "gcc", "clang", "zig", "cl" }
end

require("nvim-treesitter.configs").setup({
	ensure_installed = {
		"lua",
		"c",
		"cpp",
		"html",
		"css",
		"javascript",
		"typescript",
		"tsx",
		"dart",
		"java",
		"python",
		"json",
		"yaml",
		"markdown",
		"markdown_inline",
		"sql",
		"dockerfile",
		"xml",
		"bash",
		"regex",
		"gitignore",
		"vim",
		"vimdoc",
	},
	sync_install = false,
	auto_install = false,

	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
		disable = function(_, buf)
			return vim.b[buf].bigfile == true
		end,
	},

	indent = {
		enable = true,
	},
})
