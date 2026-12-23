-- Bật Lua bytecode cache của Neovim để khởi động & nạp plugin nhanh hơn
if vim.loader then
    vim.loader.enable()
end

-- Đặt <leader> là phím Space trước khi nạp keymaps và lazy.nvim
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config")
require("plugins")
