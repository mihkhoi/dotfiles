local dap = require("dap")
local dapui = require("dapui")

pcall(function()
    require("mason-nvim-dap").setup({
        ensure_installed = { "codelldb" },
    })
end)

local is_win = vim.fn.has("win32") == 1
local codelldb_bin = vim.fs.joinpath(
    vim.fn.stdpath("data"),
    "mason",
    "packages",
    "codelldb",
    "extension",
    "adapter",
    is_win and "codelldb.exe" or "codelldb"
)

if vim.fn.executable(codelldb_bin) == 1 then
    dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
            command = codelldb_bin,
            args = { "--port", "${port}" },
            detached = not is_win,
        },
    }
else
    vim.notify(
        "Chưa cài debugger 'codelldb' — chạy :MasonInstall codelldb để bật Debug C/C++/Rust.",
        vim.log.levels.WARN
    )
end

dap.configurations.cpp = {
    {
        name = "Launch file",
        type = "codelldb",
        request = "launch",
        program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
        end,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
        args = {},
        terminal = "integrated",
    },
}

dap.configurations.c = dap.configurations.cpp
dap.configurations.rust = dap.configurations.cpp

dapui.setup()

dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end
