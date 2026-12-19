local ok, alpha = pcall(require, "alpha")
if not ok then
	return
end

local dashboard = require("alpha.themes.dashboard")

vim.api.nvim_create_user_command("OpenDefaultProject", function()
	local project_dir = vim.env.NVIM_PROJECT_DIR
	if project_dir and vim.fn.isdirectory(project_dir) == 1 then
		vim.cmd("cd " .. vim.fn.fnameescape(project_dir))
	end
	vim.cmd("Telescope find_files")
end, { desc = "Open default project directory" })

dashboard.section.header.val = {
	[[                               __                ]],
	[[  ___     ___    ___   __  __ /\_\    ___ ___    ]],
	[[ / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\  ]],
	[[/\ \_/\ \/\  __//\ \_\ \ \ \_/ |\ \ \/\ \/\ \/\ \ ]],
	[[\ \_\ \_\ \____\ \____/\ \___/  \ \_\ \_\ \_\ \_\]],
	[[ \/_/\/_/\/____/\/___/  \/__/    \/_/\/_/\/_/\/_/]],
}

dashboard.section.buttons.val = {
	dashboard.button("f", "  Find file", "<cmd>Telescope find_files<CR>"),
	dashboard.button("e", "  New file", "<cmd>ene <BAR> startinsert<CR>"),
	dashboard.button("p", "  Open Project", "<cmd>OpenDefaultProject<CR>"),
	dashboard.button("s", "  Restore Session", "<cmd>lua require('persistence').load()<CR>"),
	dashboard.button("r", "  Recently used files", "<cmd>Telescope oldfiles<CR>"),
	dashboard.button("t", "  Find text", "<cmd>Telescope live_grep<CR>"),
	dashboard.button("c", "  Configuration", "<cmd>e $MYVIMRC<CR>"),
	dashboard.button("q", "  Quit Neovim", "<cmd>qa<CR>"),
}

dashboard.section.footer.val = "🎉 Happy coding with Neovim!"

dashboard.section.header.opts.hl = "Include"
dashboard.section.buttons.opts.hl = "Keyword"
dashboard.section.footer.opts.hl = "Type"
dashboard.opts.opts.noautocmd = true

alpha.setup({
	layout = {
		{ type = "padding", val = 4 },
		dashboard.section.header,
		{ type = "padding", val = 2 },
		dashboard.section.buttons,
		{ type = "padding", val = 2 },
		dashboard.section.footer,
	},
	opts = dashboard.opts,
})
