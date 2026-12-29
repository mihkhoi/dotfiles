local jdtls = require("jdtls")

-- Tự động quét các JDK có sẵn trên máy (đa nền tảng Windows/Linux/macOS, không hardcode đường dẫn)
local function detect_java_runtimes()
    local runtimes = {}
    local seen = {}
    local search_roots = {}

    if vim.env.JAVA_HOME and vim.uv.fs_stat(vim.env.JAVA_HOME) then
        table.insert(search_roots, vim.env.JAVA_HOME)
    end

    local parent_dirs = vim.fn.has("win32") == 1
            and { "C:/Program Files/Java", "C:/Program Files/Eclipse Adoptium", "C:/Program Files/Microsoft" }
        or { "/usr/lib/jvm", "/Library/Java/JavaVirtualMachines" }

    for _, dir in ipairs(parent_dirs) do
        if vim.uv.fs_stat(dir) then
            for name, ftype in vim.fs.dir(dir) do
                if ftype == "directory" then
                    table.insert(search_roots, dir .. "/" .. name)
                end
            end
        end
    end

    for _, jdk_path in ipairs(search_roots) do
        local ver = jdk_path:match("jdk%-?(%d+)") or jdk_path:match("java%-?(%d+)") or jdk_path:match("temurin%-?(%d+)")
        if ver and not seen[ver] then
            seen[ver] = true
            table.insert(runtimes, {
                name = "JavaSE-" .. ver,
                path = jdk_path:gsub("\\", "/"),
            })
        end
    end
    return runtimes
end

local function start_jdtls()
    -- Không khởi chạy jdtls nếu máy chưa cài JDK để tránh crash khi mở nhầm file .java
    if vim.fn.executable("java") == 0 then
        return
    end
    local is_win = vim.fn.has("win32") == 1
    local mason_jdtls = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "packages", "jdtls")
    local jdtls_bin = vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", is_win and "jdtls.cmd" or "jdtls")
    if vim.fn.executable(jdtls_bin) == 0 then
        jdtls_bin = vim.fn.exepath("jdtls")
    end
    if jdtls_bin == "" or vim.fn.executable(jdtls_bin) == 0 then
        return
    end

    local root_dir = jdtls.setup.find_root({ "pom.xml", "mvnw", "gradlew", "build.gradle", "build.gradle.kts", ".git" })
        or vim.fn.getcwd()
    local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t") .. "_" .. vim.fn.sha256(root_dir):sub(1, 8)
    local workspace_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "jdtls-workspace", project_name)

    local cmd = {
        jdtls_bin,
        "-data",
        workspace_dir,
        "--jvm-arg=-Xmx1G",
        "--jvm-arg=-XX:+UseG1GC",
        "--jvm-arg=-XX:+UseStringDeduplication",
    }

    local lombok_jar = vim.fs.joinpath(mason_jdtls, "lombok.jar")
    if vim.uv.fs_stat(lombok_jar) then
        table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok_jar)
    end

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    jdtls.start_or_attach({
        cmd = cmd,
        root_dir = root_dir,
        capabilities = capabilities,
        flags = {
            debounce_text_changes = 150,
        },
        settings = {
            java = {
                autobuild = { enabled = true },
                configuration = {
                    updateBuildConfiguration = "automatic",
                    runtimes = detect_java_runtimes(),
                },
                import = {
                    maven = { enabled = true },
                },
                maven = {
                    downloadSources = false,
                },
                format = {
                    enabled = true,
                    insertSpaces = true,
                    tabSize = 4,
                },
                signatureHelp = { enabled = true },
                contentProvider = { preferred = "fernflower" },
                completion = {
                    favoriteStaticMembers = {
                        "org.junit.jupiter.api.Assertions.*",
                        "org.mockito.Mockito.*",
                    },
                },
            },
        },
        on_attach = function(_, bufnr)
            local opts = { noremap = true, silent = true, buffer = bufnr }
            vim.keymap.set(
                "n",
                "<leader>jo",
                jdtls.organize_imports,
                vim.tbl_extend("force", opts, { desc = "Java Organize Imports" })
            )
            vim.keymap.set(
                "n",
                "<leader>jv",
                jdtls.extract_variable,
                vim.tbl_extend("force", opts, { desc = "Java Extract Variable" })
            )
            vim.keymap.set("v", "<leader>jm", function()
                jdtls.extract_method(true)
            end, vim.tbl_extend("force", opts, { desc = "Java Extract Method" }))
            vim.keymap.set(
                "n",
                "<leader>ju",
                jdtls.update_project_config,
                vim.tbl_extend("force", opts, { desc = "Java Reload Maven/Gradle Config" })
            )
            vim.keymap.set("n", "<leader>jr", function()
                for _, client in ipairs(vim.lsp.get_clients({ name = "jdtls" })) do
                    client:stop(true)
                end
                vim.defer_fn(function()
                    vim.fn.delete(workspace_dir, "rf")
                    start_jdtls()
                    vim.notify("Đã xóa cache JDTLS và nạp lại project Java!", vim.log.levels.INFO)
                end, 400)
            end, vim.tbl_extend("force", opts, { desc = "Java Clean JDTLS Cache & Restart" }))
        end,
    })
end

local group = vim.api.nvim_create_augroup("UserJdtlsAttach", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "java",
    callback = start_jdtls,
})

-- Kích hoạt ngay cho buffer .java đầu tiên vừa kích hoạt lazy-load
if vim.bo.filetype == "java" then
    start_jdtls()
end
