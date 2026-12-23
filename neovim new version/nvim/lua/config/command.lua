local is_win = vim.fn.has("win32") == 1

local function quote(s)
    return '"' .. s .. '"'
end

--- Tạo lệnh biên dịch (tùy chọn) và lệnh chạy cho file hiện tại
local function build_run_spec()
    local ft = vim.bo.filetype
    local file = vim.fn.expand("%:p")
    local name = vim.fn.expand("%:t:r")
    local dir = vim.fn.expand("%:p:h")
    local exe = vim.fs.joinpath(dir, name .. (is_win and ".exe" or ""))

    if ft == "cpp" then
        return { req = "g++", compile = "g++ " .. quote(file) .. " -o " .. quote(exe), run = quote(exe) }
    elseif ft == "c" then
        return { req = "gcc", compile = "gcc " .. quote(file) .. " -o " .. quote(exe), run = quote(exe) }
    elseif ft == "rust" then
        return { req = "rustc", compile = "rustc " .. quote(file) .. " -o " .. quote(exe), run = quote(exe) }
    elseif ft == "go" then
        return { req = "go", run = "go run " .. quote(file) }
    elseif ft == "python" then
        local py = is_win and "python" or "python3"
        return { req = py, run = py .. " " .. quote(file) }
    elseif ft == "javascript" then
        return { req = "node", run = "node " .. quote(file) }
    elseif ft == "java" then
        return { req = "javac", compile = "javac " .. quote(file), run = "java -cp " .. quote(dir) .. " " .. name }
    elseif ft == "php" then
        return { req = "php", run = "php " .. quote(file) }
    elseif ft == "ruby" then
        return { req = "ruby", run = "ruby " .. quote(file) }
    elseif ft == "dart" then
        return { req = "dart", run = "dart run " .. quote(file) }
    elseif ft == "zig" then
        return { req = "zig", run = "zig run " .. quote(file) }
    elseif ft == "sh" or ft == "bash" then
        return { req = "bash", run = "bash " .. quote(file) }
    elseif ft == "html" then
        return { browser = file }
    end

    return nil, ft
end

local function run_code(external)
    vim.cmd("write")
    local spec, unsupported_ft = build_run_spec()
    if not spec then
        vim.notify("Filetype [" .. unsupported_ft .. "] chưa được hỗ trợ chạy nhanh.", vim.log.levels.WARN)
        return
    end

    if spec.req and vim.fn.executable(spec.req) == 0 then
        vim.notify(
            "Chưa tìm thấy '" .. spec.req .. "' trong PATH — xem README.md để cài SDK ngôn ngữ này.",
            vim.log.levels.WARN
        )
        return
    end

    if spec.browser then
        vim.ui.open(spec.browser)
        return
    end

    if spec.compile then
        local ok = os.execute(spec.compile)
        if ok ~= 0 and ok ~= true then
            vim.notify("Biên dịch thất bại!", vim.log.levels.ERROR)
            return
        end
    end

    if external and is_win then
        os.execute('start cmd /c "' .. spec.run .. ' & pause"')
        return
    end

    local winid = vim.fn.bufwinid(vim.api.nvim_get_current_buf())
    if winid ~= -1 then
        vim.api.nvim_set_current_win(winid)
    end
    vim.cmd("belowright split | resize 8 | terminal " .. spec.run)
    vim.cmd("startinsert")
end

vim.api.nvim_create_user_command("CompileAndRunCodeOut", function()
    run_code(true)
end, { desc = "Compile and run current file in external console" })

vim.api.nvim_create_user_command("CompileAndRunCodeIn", function()
    run_code(false)
end, { desc = "Compile and run current file in split terminal" })
