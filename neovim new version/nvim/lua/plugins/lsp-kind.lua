require("lspkind").init({
    -- Hiển thị cả biểu tượng và chữ
    mode = "symbol_text",

    -- Dùng bộ Codicons chuẩn VS Code (tương thích 100% cả Nerd Font v2 lẫn v3, không bao giờ hiện dấu ?)
    preset = "codicons",

    -- Bổ sung các symbol mở rộng bằng mã Codicons/FontAwesome hợp lệ
    symbol_map = {
        TypeAlias = "",
        Parameter = "",
        StaticMethod = "",
        Macro = "",
        Boolean = "",
        Number = "",
        String = "",
        Array = "",
        Object = "",
        Key = "",
        Null = "",
        Namespace = "",
        Package = "",
    },
})
