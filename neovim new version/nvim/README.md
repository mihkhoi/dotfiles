# Hướng dẫn cài đặt & sử dụng Neovim (v2 — Lazy.nvim Plug & Play)

Bộ cấu hình Neovim hiện đại, đa nền tảng (**Windows / macOS / Linux**), tối ưu tốc độ khởi động (~45 ms), chống timeout LSP khi lưu file và **tải về là dùng luôn** cho học tập lẫn làm dự án/đồ án (Flutter, Java Spring Boot, Web/TypeScript/Tailwind, Python, C/C++, Docker, SQL, Markdown).

---

## Mục lục
1. [Lịch sử phiên bản (v1 vs v2)](#1-lịch-sử-phiên-bản-v1-vs-v2)
2. [Cài môi trường trước khi tải source (theo từng hệ điều hành)](#2-cài-môi-trường-trước-khi-tải-source-theo-từng-hệ-điều-hành)
3. [Tải cấu hình Neovim về máy & chạy lần đầu (Plug & Play)](#3-tải-cấu-hình-neovim-về-máy--chạy-lần-đầu-plug--play)
4. [Cấu trúc thư mục & Quản lý Plugin với `lazy.nvim`](#4-cấu-trúc-thư-mục--quản-lý-plugin-với-lazynvim)
5. [LSP, Format bất đồng bộ, Debug & Highlight code](#5-lsp-format-bất-đồng-bộ-debug--highlight-code)
6. [Bảng phím tắt đầy đủ (`<leader>` = `Space`)](#6-bảng-phím-tắt-đầy-đủ-leader--space)
7. [Lưu ý nâng cao (C++, Java, Flutter, Neovide & Hiệu ứng mượt)](#7-lưu-ý-nâng-cao-c-java-flutter-neovide--hiệu-ứng-mượt)
8. [Khắc phục lỗi thường gặp (Troubleshooting)](#8-khắc-phục-lỗi-thường-gặp-troubleshooting)

---

## 1. Lịch sử phiên bản (v1 vs v2)

| Hạng mục | **v1 (Cũ — Packer)** | **v2 (Mới — Lazy.nvim, hiện tại)** |
| --- | --- | --- |
| **Yêu cầu Neovim** | Neovim `>= 0.9` | **Neovim `>= 0.11`** *(khuyến nghị `0.11+` hoặc `0.12-dev`)* |
| **Plugin Manager** | `packer.nvim` *(đã ngừng bảo trì)* | **`lazy.nvim`** + `vim.loader.enable()` (lazy-load, có `lazy-lock.json`) |
| **Thời gian khởi động** | ~790 ms | **~45 ms** *(nhanh hơn ~17 lần)* |
| **Cấu hình LSP** | `lspconfig.*.setup()` cũ | **API chuẩn Neovim 0.11/0.12** (`vim.lsp.config` + `vim.lsp.enable` + `LspAttach`) + debounce `150ms` |
| **Format khi lưu** | `none-ls` đồng bộ *(dễ timeout trên Windows)* | **`conform.nvim`** bất đồng bộ (`format_after_save`) — `:w` phản hồi tức thì, hết timeout |
| **Tự cài tool máy mới** | `mason-lspconfig` + `mason-null-ls` | **`mason.nvim` + `mason-lspconfig` + `mason-tool-installer`** (tự tải nền toàn bộ LSP/Formatter/DAP) |
| **Statusline, Git & Terminal** | `vim-airline` + `vim-gitgutter` + `vim-floaterm` (Vimscript) | **`lualine.nvim`** *(Dracula + tabline + bộ đếm lỗi ` 0  0` & nút bấm **` Problems`**)* + **`gitsigns.nvim`** + **`toggleterm.nvim`** *(100% Lua, kiểu nổi góc trên-phải giống Floaterm)* |
| **Gợi ý & Trợ lực dự án** | Chỉ có `cmp-nvim-lsp` | Bổ sung **`cmp-buffer`**, **`cmp-path`**, **`cmp_luasnip`**, **`friendly-snippets`**, **`which-key`**, **`trouble`**, **`todo-comments`**, **`persistence`** *(nhớ phiên)*, **`grug-far`** *(Find & Replace toàn dự án)*, **`nvim-colorizer`** *(tô màu mã Hex/Tailwind/Flutter)*, **`nvim-surround`**, **`BigFileGuard`** |
| **Ngôn ngữ hỗ trợ sẵn** | Lua, C/C++, HTML/CSS/TS, Flutter | Mở rộng thêm **Java Spring Boot (`nvim-jdtls` + Lombok)**, **Python (`pyright` + `ruff`)**, **Tailwind**, **Docker**, **YAML**, **JSON**, **Markdown**, **SQL/XML** (23 parser Treesitter) |
| **Phím `<leader>` & Menu** | `\` *(mặc định)* | **`Space`** — bấm hiện menu **`which-key`** ngay lập tức (`0ms`), màu popup LSP/cmp tách nền rõ (`#191a21` + viền `#bd93f9`) |
| **Đa nền tảng** | Đường dẫn cố định Windows | Tự động nhận diện **Windows / macOS / Linux** *(0 đường dẫn hardcode)* |

---

## 2. Cài môi trường trước khi tải source (theo từng hệ điều hành)

> **Cần chuẩn bị trước khi mở Neovim lần đầu:**
> - **Bắt buộc:** Neovim `>= 0.11`, **Git**, **Node.js** *(cho web/pyright/prettier/docker/yaml)*, **Python 3** *(cho pip/pynvim/clang-format)*, **GCC hoặc Clang** *(biên dịch Treesitter)*, **ripgrep (`rg`)** & **fd** *(cho Telescope tìm file/tìm chữ)*, và font **[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)**.
> - **Tùy theo dự án bạn code:** **Java JDK 17/21/25 + Maven** *(cho Spring Boot)*, **Flutter SDK** *(cho Dart/Flutter)*.

### A. Windows (10 / 11)

Khuyến nghị dùng **[Scoop](https://scoop.sh/)** (không cần quyền Admin, gọn sạch) hoặc **[Winget](https://learn.microsoft.com/windows/package-manager/winget/)**:

1. **Cài Scoop** *(mở PowerShell thường — không cần quyền Admin)*:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```
2. **Cài bộ công cụ cốt lõi** *(1 dòng cài đủ hết)*:
   ```powershell
   scoop install neovim git nodejs python gcc ripgrep fd
   ```
   <details>
   <summary>Hoặc cài bằng Winget (có sẵn trên Windows 10/11, nếu không dùng Scoop)</summary>

   ```powershell
   winget install Neovim.Neovim Git.Git OpenJS.NodeJS.LTS Python.Python.3.12 BurntSushi.ripgrep.MSVC sharkdp.fd BrechtSanders.WinLibs.POSIX.UCRT
   ```
   *(Hoặc tải thủ công từng phần mềm từ trang chủ: [Neovim Releases](https://github.com/neovim/neovim/releases), [Git](https://git-scm.com/downloads), [Node.js](https://nodejs.org/en/download), [Python](https://www.python.org/downloads/), [WinLibs GCC/MinGW](https://winlibs.com/) — chọn bản **không có** chữ `without`)*
   </details>
3. **Cài Font & Terminal đẹp** *(bắt buộc để hiện đúng toàn bộ icon)*:
   - Tải gói **[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)** (`JetBrainsMono.zip`), giải nén, bôi đen các file `.ttf` → chuột phải → **Install** *(hoặc **Install for all users**)*.
   - Mở **Windows Terminal** → bấm `Ctrl + ,` *(Settings)* → **Profiles** → **Defaults** → **Appearance** → **Font face** → chọn **`JetBrainsMono Nerd Font`** → **Save**.
   - Tham khảo thêm thiết lập terminal tại: [mihkhoi/dotfiles/terminal](https://github.com/mihkhoi/dotfiles/tree/master/terminal).
4. **Đóng và mở lại PowerShell / Windows Terminal** để Windows nạp đầy đủ `PATH` mới, sau đó cài provider tùy chọn *(để `:checkhealth vim.provider` xanh hoàn toàn)*:
   ```powershell
   npm install -g neovim
   pip install pynvim
   ```

---

### B. macOS (Apple Silicon / Intel)

1. **Cài [Homebrew](https://brew.sh/)** *(nếu chưa có)*:
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```
2. **Cài toàn bộ công cụ cần thiết + Nerd Font:**
   ```bash
   brew install neovim git node python ripgrep fd
   xcode-select --install
   brew install --cask font-jetbrains-mono-nerd-font
   ```
3. **Provider tùy chọn:**
   ```bash
   npm install -g neovim
   pip3 install pynvim
   ```
4. Chọn **JetBrainsMono Nerd Font** trong iTerm2 / Kitty / WezTerm / Ghostty / Terminal.

---

### C. Linux (Ubuntu / Debian & Arch Linux)

#### Ubuntu / Debian
> Lưu ý: `apt install neovim` trên Ubuntu cũ thường là bản `< 0.11` không đủ phiên bản. Hãy cài Neovim mới nhất từ [GitHub Releases](https://github.com/neovim/neovim/releases) (AppImage / `.tar.gz`) hoặc PPA.

```bash
sudo apt update
sudo apt install -y git curl build-essential python3 python3-pip python3-venv ripgrep fd-find nodejs npm

# Tạo symlink `fd` vì Ubuntu đặt tên là `fdfind`
mkdir -p ~/.local/bin
ln -sf "$(which fdfind)" ~/.local/bin/fd

# Cài Neovim bản mới nhất (x86_64)
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
echo 'export PATH="$PATH:/opt/nvim-linux-x86_64/bin:$HOME/.local/bin"' >> ~/.bashrc
source ~/.bashrc
```

*(Tải thêm [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads), giải nén vào `~/.local/share/fonts`, chạy `fc-cache -fv` rồi chọn font này trong phần Preferences của Terminal.)*

#### Arch Linux / Manjaro
```bash
sudo pacman -S --needed neovim git base-devel nodejs npm python python-pip ripgrep fd ttf-jetbrains-mono-nerd
```

---

### Kiểm tra môi trường trước khi tải source (chung cho mọi HĐH)

Mở terminal chạy kiểm tra nhanh:
```bash
nvim --version   # Yêu cầu >= 0.11.0
git --version
node --version
python --version # hoặc python3 --version trên macOS/Linux
gcc --version    # hoặc clang --version
rg --version
fd --version
```

---

## 3. Tải cấu hình Neovim về máy & chạy lần đầu (Plug & Play)

### Bước 1: Sao lưu cấu hình cũ *(nếu máy đã từng cài Neovim)*

- **Windows (PowerShell):**
  ```powershell
  if (Test-Path "$env:LOCALAPPDATA\nvim") { Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" }
  if (Test-Path "$env:LOCALAPPDATA\nvim-data") { Move-Item "$env:LOCALAPPDATA\nvim-data" "$env:LOCALAPPDATA\nvim-data.bak" }
  ```
- **macOS / Linux:**
  ```bash
  mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
  mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null || true
  ```

### Bước 2: Tải thư mục cấu hình vào đúng đường dẫn

| Hệ điều hành | Đường dẫn thư mục cấu hình *(chứa trực tiếp file `init.lua`)* |
| --- | --- |
| **Windows** | `%LOCALAPPDATA%\nvim` *(VD: `C:\Users\<TenUser>\AppData\Local\nvim`)* |
| **macOS / Linux** | `~/.config/nvim` |

- **Cách 1 — Tải nhanh bằng Git *(khuyến nghị — chỉ tải đúng thư mục `neovim new version/nvim`, ~60 KB)*:**
  - **Windows (PowerShell):**
    ```powershell
    git clone --depth 1 --filter=blob:none --sparse https://github.com/mihkhoi/dotfiles.git "$env:TEMP\dotfiles-nvim"
    git -C "$env:TEMP\dotfiles-nvim" sparse-checkout set "neovim new version/nvim"
    Copy-Item "$env:TEMP\dotfiles-nvim\neovim new version\nvim" "$env:LOCALAPPDATA\nvim" -Recurse
    Remove-Item "$env:TEMP\dotfiles-nvim" -Recurse -Force
    ```
  - **macOS / Linux:**
    ```bash
    git clone --depth 1 --filter=blob:none --sparse https://github.com/mihkhoi/dotfiles.git /tmp/dotfiles-nvim
    git -C /tmp/dotfiles-nvim sparse-checkout set "neovim new version/nvim"
    mkdir -p ~/.config
    cp -r "/tmp/dotfiles-nvim/neovim new version/nvim" ~/.config/nvim
    rm -rf /tmp/dotfiles-nvim
    ```
- **Cách 2 — Tải file ZIP *(nếu không dùng Git)*:**
  1. Vào trang [github.com/mihkhoi/dotfiles](https://github.com/mihkhoi/dotfiles) → bấm nút xanh **Code** → **Download ZIP** rồi giải nén.
  2. Vào thư mục `dotfiles-master/neovim new version/` → **chép thư mục `nvim`** vào `%LOCALAPPDATA%\` *(Windows)* hoặc `~/.config/` *(macOS/Linux)* sao cho file `init.lua` nằm trực tiếp ở `%LOCALAPPDATA%\nvim\init.lua` hoặc `~/.config/nvim/init.lua` — **tránh bị lồng 2 lớp thư mục** `nvim/nvim/init.lua`.

### Bước 3: Mở Neovim lần đầu — Tự động cài mọi thứ!

```bash
nvim
```

Khi mở lần đầu *(chờ khoảng **1–3 phút** tùy tốc độ mạng, không cần thao tác thủ công)*:
1. **`lazy.nvim`** tự động tải về và cài toàn bộ plugin khớp chính xác phiên bản trong `lazy-lock.json`.
2. Mở thử 1 file code bất kỳ (hoặc chờ ~3 giây) → **`Mason`** tự tải nền toàn bộ LSP, Formatter và Debugger *(có thể gõ `:Mason` để xem thanh tiến độ)*.
3. **`nvim-treesitter`** tự biên dịch đủ **23 parser** highlight code bằng `gcc`/`clang`.
4. Sau khi mọi thứ cài xong, bấm `:qa` thoát Neovim rồi **mở lại một lần**; gõ `:checkhealth` để xác nhận môi trường đã sẵn sàng.

### Bước 4: Cách mở dự án để làm việc hằng ngày

Nên di chuyển vào **thư mục gốc dự án** trước khi mở Neovim để cây thư mục (`NvimTree`), tìm kiếm (`Telescope`), Git và LSP nhận đúng root project:

```bash
cd /duong/dan/toi/du-an-cua-ban
nvim .
```

- Muốn gỡ bỏ và quay về cấu hình cũ đã sao lưu ở Bước 1: xóa thư mục `nvim` & `nvim-data` *(Windows)* hoặc `~/.config/nvim` & `~/.local/share/nvim` *(macOS/Linux)* rồi đổi tên bản `.bak` trở lại.

---

## 4. Cấu trúc thư mục & Quản lý Plugin với `lazy.nvim`

### A. Cấu trúc thư mục cấu hình

```text
nvim/
├── init.lua                        # Điểm vào: bật vim.loader, đặt <leader> = Space, nạp config & plugins
├── lazy-lock.json                  # Khóa phiên bản plugin giúp cài trên máy mới luôn đồng nhất
├── lua/
│   ├── config/
│   │   ├── options.lua             # Tùy chọn cơ bản, PATH Mason, BigFileGuard, nhớ vị trí con trỏ
│   │   ├── keymaps.lua             # Toàn bộ phím tắt chung (cửa sổ, buffer, LSP, DAP, biên dịch nhanh)
│   │   ├── command.lua             # Lệnh biên dịch & chạy nhanh đa nền tảng (<A-1>, <A-2>)
│   │   └── format/                 # Quy tắc format dùng chung (.prettierrc, .clang-format)
│   └── plugins/
│       ├── init.lua                # Danh sách toàn bộ plugin lazy.nvim + bảng màu Dracula/NvChad
│       ├── lsp.lua & mason.lua     # Cấu hình LSP (Neovim 0.11/0.12 API) & tự cài tool Mason
│       ├── conform.lua             # Format bất đồng bộ khi lưu (không timeout)
│       ├── jdtls.lua & flutter.lua # Cấu hình riêng cho Java Spring Boot & Flutter/Dart
│       ├── cmp.lua & treesitter.lua# Gợi ý code + 23 parser highlight
│       ├── lualine.lua             # Thanh trạng thái (bộ đếm lỗi + nút Problems) & Tabline đánh số
│       ├── toggleterm.lua          # Terminal nổi kiểu Floaterm (100% Lua)
│       ├── which-key.lua           # Menu chọn phím tắt hiện ngay khi bấm Space
│       └── telescope.lua, git.lua, nvim-tree.lua, noice.lua, dap.lua, alpha-nvim.lua...
└── README.md                       # Tài liệu hướng dẫn này
```

### B. Quản lý Plugin với `lazy.nvim`

Cấu hình mới thay `packer.nvim` bằng **[lazy.nvim](https://github.com/folke/lazy.nvim)**. Toàn bộ danh sách plugin nằm gọn trong [lua/plugins/init.lua](lua/plugins/init.lua), mỗi plugin có file cấu hình riêng trong `lua/plugins/`.

Các lệnh thường dùng của `lazy.nvim`:
```vim
:Lazy          " Mở giao diện quản lý plugin (xem trạng thái, thời gian nạp từng plugin)
:Lazy sync     " Cài plugin mới, xóa plugin đã bỏ và cập nhật
:Lazy install  " Chỉ cài các plugin còn thiếu
:Lazy update   " Cập nhật toàn bộ plugin (cập nhật lazy-lock.json)
:Lazy clean    " Xóa các plugin không còn khai báo trong init.lua
:Lazy restore  " Khôi phục chính xác phiên bản plugin theo lazy-lock.json
:Lazy profile  " Đo chi tiết thời gian khởi động của từng plugin
```

**Muốn thêm plugin mới:**
1. Thêm block plugin vào [lua/plugins/init.lua](lua/plugins/init.lua) *(nên gắn `event`, `ft`, `cmd` hoặc `keys` để lazy-load giữ tốc độ mở ~45 ms)*.
2. Tạo file cấu hình tương ứng trong `lua/plugins/<ten-plugin>.lua`.
3. Mở lại Neovim hoặc chạy `:Lazy sync`.

---

## 5. LSP, Format bất đồng bộ, Debug & Highlight code

### A. Cài tự động bằng Mason ([lua/plugins/mason.lua](lua/plugins/mason.lua))

Cấu hình dùng **`mason.nvim`** + **`mason-lspconfig.nvim`** + **`mason-tool-installer.nvim`** để tự cài toàn bộ công cụ trên máy mới:

| Nhóm | Công cụ cài tự động | Ngôn ngữ / Mục đích |
| --- | --- | --- |
| **LSP Servers** | `lua_ls`, `ts_ls`, `html`, `cssls`, `tailwindcss`, `pyright`, `clangd`, `jdtls`, `yamlls`, `jsonls`, `dockerls`, `marksman` | Lua, JS/TS/React, HTML/CSS/Tailwind, Python, C/C++, Java/Spring Boot, YAML, JSON, Docker, Markdown |
| **LSP ngoài Mason** | `dartls` *(tự nhận từ Flutter SDK qua `flutter-tools.nvim`)* | Flutter / Dart |
| **Formatters** | `stylua`, `prettier`, `clang-format`, `ruff` *(+ `dart_format` từ Flutter SDK)* | Format bất đồng bộ qua **`conform.nvim`** |
| **Debugger (DAP)** | `codelldb` | Debug C / C++ / Rust qua `nvim-dap` + `nvim-dap-ui` |

- Cài/gỡ thủ công bất cứ lúc nào bằng `:Mason` hoặc `:MasonToolsInstall`.
- Thêm LSP mới: cài trong Mason rồi thêm tên server vào bảng `enabled_servers` trong [lua/plugins/lsp.lua](lua/plugins/lsp.lua).

### B. Format bất đồng bộ với `conform.nvim` ([lua/plugins/conform.lua](lua/plugins/conform.lua))

- Thay thế hoàn toàn `none-ls.nvim` bằng **`conform.nvim`** với chế độ `format_after_save` bất đồng bộ (timeout 5 giây, fallback sang LSP) → bấm `:w` lưu ngay lập tức, **không bao giờ bị treo hay báo timeout LSP**.
- Kiểm tra formatter đang chạy cho file hiện tại: `:ConformInfo`.
- Hai file quy tắc format dùng chung nằm trong `lua/config/format/` *(tự động nhận đường dẫn theo `stdpath("config")` trên mọi máy)*:
  - [lua/config/format/.prettierrc](lua/config/format/.prettierrc) *(JS/TS/HTML/CSS/JSON/YAML/Markdown)*
  - [lua/config/format/.clang-format](lua/config/format/.clang-format) *(C/C++)*

Ví dụ tùy biến thêm file `.clang-format`:
```yaml
BasedOnStyle: LLVM            # LLVM, Google, Chromium, Mozilla, WebKit, Microsoft
IndentWidth: 4                # Số khoảng trắng thụt lề
TabWidth: 4                   # Chiều rộng tab
UseTab: Never                 # Never, ForIndentation, Always
ColumnLimit: 0                # 0 = không tự xuống dòng; hoặc đặt 100 / 120
BreakBeforeBraces: Attach     # Attach, Allman, Linux, Mozilla, Stroustrup, WebKit
AllowShortFunctionsOnASingleLine: None
PointerAlignment: Right       # Left: int* x; Right: int *x;
```

Giải thích một số tùy chọn `.clang-format` phổ biến:

| Thuộc tính | Giải thích |
| --- | --- |
| **BasedOnStyle** | Chọn bộ quy tắc gốc, các dòng bên dưới sẽ ghi đè tùy chọn riêng |
| **BreakBeforeBraces** | Điều khiển dấu `{` nằm cùng dòng (`Attach`) hay xuống dòng mới (`Allman`) |
| **AllowShortFunctionsOnASingleLine** | Có cho phép gom hàm ngắn trên 1 dòng hay không |
| **AlignAfterOpenBracket** | Canh thẳng các tham số hàm sau dấu ngoặc mở `(` |
| **SpaceBeforeParens** | Thêm khoảng trắng trước dấu `(` của hàm hoặc câu lệnh điều khiển |
| **PointerAlignment** | Vị trí dấu `*` / `&` dính vào kiểu (`Left`) hay dính vào tên biến (`Right`) |
| **IndentCaseLabels** | Thụt lề nhãn `case` bên trong khối `switch` |

### C. Highlight code với `nvim-treesitter` ([lua/plugins/treesitter.lua](lua/plugins/treesitter.lua))

Đã cài sẵn **23 parser**: `lua`, `c`, `cpp`, `html`, `css`, `javascript`, `typescript`, `tsx`, `dart`, `java`, `python`, `json`, `yaml`, `markdown`, `markdown_inline`, `sql`, `dockerfile`, `xml`, `bash`, `regex`, `gitignore`, `vim`, `vimdoc`.

Cài thêm ngôn ngữ khác bất kỳ lúc nào:
```vim
:TSInstall <ten-ngon-ngu>
:TSUpdate
```

### D. Debug với `nvim-dap` ([lua/plugins/dap.lua](lua/plugins/dap.lua))

- Đã cấu hình sẵn `codelldb` đa nền tảng cho C / C++ / Rust và tự động mở/đóng giao diện `dap-ui` khi debug.
- Xem thêm cách thêm adapter cho các ngôn ngữ khác tại: [nvim-dap Debug Adapter installation](https://codeberg.org/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation).

---

## 6. Bảng phím tắt đầy đủ (`<leader>` = `Space`)

> **Mẹo nhớ phím nhanh:** Chỉ cần bấm **`Space`**, menu **`which-key`** sẽ hiện lên **ngay lập tức** để bạn nhìn và chọn phím tắt theo từng nhóm (bấm **`<Space>?`** để xem riêng các phím tắt cục bộ của ngôn ngữ đang mở)!

### A. Điều hướng, Buffer & Soạn thảo chung
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>` | Normal / Visual | Mở ngay menu chọn phím tắt **`which-key`** |
| `<Space>?` | Normal | Xem riêng phím tắt cục bộ của file/ngôn ngữ đang mở |
| `<C-n>` / `<Space>e` | Normal | Bật / tắt cây thư mục **NvimTree** |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Chuyển nhanh giữa các cửa sổ split *(NvimTree ↔ Code)* |
| `<M-j>` / `<M-k>` | Normal / Visual | Đẩy dòng hoặc đoạn code đang chọn lên / xuống (`Alt + j/k`) |
| `<Space>1` .. `<Space>9` | Normal | Nhảy thẳng tới tab buffer theo số thứ tự trên thanh Tabline |
| `<S-Tab>` / `<Space>bn` / `<Space>bp` | Normal | Chuyển buffer tiếp theo / trước đó |
| `<S-w>` / `<Space>bd` / `<Space>bo` | Normal | Đóng buffer hiện tại / Đóng tất cả buffer khác trừ file hiện tại |
| `<S-u>` | Normal | Redo (`:redo`) |
| `ys` / `cs` / `ds` | Normal | Bọc / đổi / xóa cặp ngoặc & nháy nhanh *(`nvim-surround`, VD: `ysiw"`, `cs"'`, `ds(`)* |
| `<Esc>` | Normal | Xóa highlight tìm kiếm (`:noh`) |
| `//` | Visual | Tìm nhanh đoạn chữ đang bôi đen |
| `<M-Left>` / `<M-Right>` | Normal | Thu hẹp / mở rộng chiều ngang cửa sổ (`Alt + Mũi tên`) |
| `<M-Up>` / `<M-Down>` | Normal | Thu gọn / tăng chiều cao cửa sổ (`Alt + Mũi tên`) |
| `gcc` / `gc` | Normal / Visual | Comment / bỏ comment nhanh dòng hoặc khối *(tích hợp sẵn Neovim)* |
| `<Space>h` | Normal | Xem lịch sử thông báo (`:NoiceHistory`) |
| `<A-1>` | Normal | Lưu, biên dịch & chạy file ở console ngoài *(C/C++/Py/JS/Java/HTML)* |
| `<A-2>` | Normal | Lưu, biên dịch & chạy file trong terminal split bên dưới |

### B. Tìm kiếm nhanh (Telescope — dùng `rg` & `fd`)
| Phím tắt | Chức năng |
| --- | --- |
| `<Space>ff` | Tìm file trong dự án (`find_files`) |
| `<Space>fg` | Tìm nội dung / chuỗi ký tự toàn dự án (`live_grep`) |
| `<Space>fb` | Tìm trong các buffer đang mở |
| `<Space>f.` | Mở danh sách file vừa dùng gần đây (`oldfiles`) |
| `<Space>fs` | Tìm nhanh hàm / class / biến trong **file hiện tại** |
| `<Space>fS` | Tìm nhanh hàm / class / controller trên **toàn dự án** |
| `<Space>ft` | Tìm tất cả `TODO` / `FIXME` / `NOTE` toàn dự án |
| `<Space>sr` | Tìm & thay thế hàng loạt **toàn dự án** (`grug-far`, hỗ trợ cả Visual mode) |
| `<Space>sf` | Tìm & thay thế nhanh trong **file hiện tại** (`grug-far`) |
| `<Space>fh` | Tìm tài liệu hướng dẫn Neovim (`help_tags`) |

### C. LSP, Format & Bảng lỗi (Trouble)
| Phím tắt | Chức năng |
| --- | --- |
| `gd` | Nhảy tới định nghĩa (`Go to Definition`) |
| `gi` | Nhảy tới phần triển khai (`Go to Implementation`) |
| `gr` | Xem tất cả nơi tham chiếu (`References`) |
| `H` | Xem tài liệu hàm / kiểu dữ liệu (`Hover Docs`) |
| `<Space>rn` | Đổi tên biến / hàm / class toàn dự án (`Rename`) |
| `<Space>ca` | Mở gợi ý sửa lỗi / import nhanh (`Code Action`) |
| `<Space>f` | Format thủ công bất đồng bộ *(Normal & Visual)* |
| `<Space>ld` | Mở popup xem chi tiết lỗi trên dòng hiện tại |
| `]d` / `[d` | Nhảy tới lỗi tiếp theo / lỗi trước đó |
| `<Space>lq` | Đưa toàn bộ lỗi file hiện tại vào Loclist |
| `<Space>xx` *(hoặc click ` Problems` dưới thanh trạng thái)* | Bật / tắt bảng **Problems** toàn dự án (`Trouble`) |
| `<Space>xd` *(hoặc click ` 0  0` dưới thanh trạng thái)* | Bật / tắt bảng **Problems** của file hiện tại (`Trouble`) |
| `<Space>xq` | Bật / tắt danh sách Quickfix (`Trouble`) |
| `<Space>rr` / `<Space>ss` | Khởi động lại LSP (`:LspRestart`) / Bật LSP (`:LspStart`) |

### D. Gợi ý code (`nvim-cmp` + `friendly-snippets`)
| Phím tắt (Insert mode) | Chức năng |
| --- | --- |
| `<C-n>` | Chọn gợi ý tiếp theo *(hoặc bật popup gợi ý)* |
| `<S-n>` | Chọn gợi ý trước đó |
| `<Tab>` | Xác nhận chèn gợi ý / mở rộng snippet *(VD: `stless`, `stful` trong Flutter)* |
| `<C-j>` | Chủ động mở danh sách gợi ý |
| `<C-e>` | Hủy / đóng popup gợi ý |
| `<C-d>` / `<C-f>` | Cuộn cửa sổ tài liệu gợi ý lên / xuống |

### E. Flutter / Dart *(tự động kích hoạt khi mở file `.dart`)*
| Phím tắt | Chức năng |
| --- | --- |
| `<Space>fr` | Chạy ứng dụng (`FlutterRun`) |
| `<Space>fH` | Hot Reload (`FlutterHotReload`) |
| `<Space>fR` | Hot Restart (`FlutterHotRestart`) |
| `<Space>fd` | Chọn thiết bị chạy (`FlutterDevices`) |
| `<Space>fo` | Bật / tắt cây Widget Outline (`FlutterOutlineToggle`) |
| `<Space>fl` | Bật / tắt cửa sổ Dev Log (`FlutterLogToggle`) |
| `<Space>fq` | Dừng ứng dụng Flutter (`FlutterQuit`) |

### F. Java / Spring Boot *(tự động kích hoạt khi mở file `.java`)*
| Phím tắt | Chức năng |
| --- | --- |
| `<Space>jo` | Sắp xếp & dọn import (`Organize Imports`) |
| `<Space>jv` | Tách biểu thức thành biến (`Extract Variable`) |
| `<Space>jm` *(Visual)* | Tách đoạn code bôi đen thành hàm (`Extract Method`) |

### G. Git (`gitsigns` + `fugitive` + `mergetool`)
| Phím tắt | Chức năng |
| --- | --- |
| `]h` / `[h` | Nhảy tới đoạn thay đổi Git tiếp theo / trước đó |
| `<Space>gp` | Xem popup diff của đoạn code vừa sửa (`Preview Hunk`) |
| `<Space>gr` | Hoàn tác đoạn vừa sửa về bản commit gần nhất (`Reset Hunk`) |
| `<Space>gb` | Bật / tắt hiển thị Git Blame ngay cuối dòng hiện tại |
| `<Space>gl` | Mở đồ thị lịch sử commit Git trong Terminal nổi |
| `<Space>mt` | Bật / tắt công cụ xử lý xung đột Merge (`MergetoolToggle`) |

### H. Terminal nổi (`toggleterm.nvim` — giao diện giống Floaterm)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<C-\>` | Normal & Terminal | Bật / tắt nhanh Terminal nổi *(không cần bấm `<Esc>` trước)* |
| `<Space>tt` | Normal | Bật / tắt Terminal nổi hiện tại |
| `<Space>to` | Normal | Mở thêm 1 cửa sổ Terminal mới *(chạy song song nhiều terminal)* |
| `<Space>tk` | Normal | Tắt hẳn Terminal hiện tại và quay lại Terminal trước |
| `<Space>tn` / `<Space>tp` | Normal | Chuyển qua lại Terminal tiếp theo / trước đó |
| `<Space>tf` | Normal | Chuyển con trỏ về cửa sổ code bên trái |
| `<Esc>` | Terminal | Thoát Terminal mode về Normal mode |

### I. Lưu & Khôi phục phiên làm việc (`persistence.nvim`)
| Phím tắt | Chức năng |
| --- | --- |
| `<Space>qs` | Khôi phục lại toàn bộ buffer đang mở dở của thư mục dự án hiện tại |
| `<Space>ql` | Khôi phục phiên làm việc gần nhất |
| `<Space>qd` | Tạm dừng lưu phiên cho lần thoát Neovim này |

### J. Debug (`nvim-dap` + `dap-ui`)
| Phím tắt | Chức năng |
| --- | --- |
| `<Space>db` | Đặt / gỡ Breakpoint |
| `<Space>dc` | Bắt đầu / Tiếp tục chạy Debug |
| `<Space>dn` | Step Over *(đi qua hàm)* |
| `<Space>di` | Step Into *(đi vào trong hàm)* |
| `<Space>do` | Step Out *(thoát khỏi hàm)* |
| `<Space>dp` | Tạm dừng (`Pause`) |
| `<Space>dl` | Xóa toàn bộ Breakpoint |
| `<Space>dq` | Kết thúc phiên Debug (`Terminate`) |

### K. Màn hình chào (`alpha-nvim`)
- `f` Tìm file · `e` Tạo file mới · `p` Mở nhanh thư mục dự án mặc định · `s` Khôi phục phiên cũ (`Restore Session`) · `r` File mở gần đây · `t` Tìm chữ toàn dự án · `c` Mở nhanh `init.lua` · `q` Thoát Neovim.
- **Tùy chỉnh nút `p` theo máy của bạn:** đặt biến môi trường `NVIM_PROJECT_DIR` trỏ tới thư mục dự án hay dùng nhất *(hoặc sửa trực tiếp trong [lua/plugins/alpha-nvim.lua](lua/plugins/alpha-nvim.lua))*. Nếu chưa đặt, nút `p` sẽ mở Telescope tìm file ngay trong thư mục hiện tại.

---

## 7. Lưu ý nâng cao (C++, Java, Flutter, Neovide & Hiệu ứng mượt)

- **C / C++:**
  - [lua/plugins/lsp.lua](lua/plugins/lsp.lua) tự ưu tiên chạy `clangd` đi cùng `g++` (MinGW, target `x86_64-w64-mingw32`) để nhận chuẩn `<bits/stdc++.h>`; nếu trên máy mới chỉ có `clangd` của Mason đi kèm `scoop install gcc`, cấu hình tự thêm `fallbackFlags` trỏ về MinGW `--sysroot`.
  - Nếu muốn dùng hàm đo thời gian cũ cho bài tập C++, bạn vẫn có thể chép file [devcpp_timer.h](https://github.com/mihkhoi/dotfiles/blob/master/neovim/devcpp_timer.h) vào thư mục `include` của MinGW *(VD: `C:\mingw64\include`)*.
- **Java / Spring Boot:**
  - `nvim-jdtls` tự quét các JDK đang cài trên máy, tự nạp `lombok.jar` từ Mason và tách thư mục workspace riêng theo hash đường dẫn từng dự án (không bị xung đột giữa nhiều backend cùng tên thư mục).
  - Lần đầu mở một dự án Maven/Gradle mới, `jdtls` cần khoảng 10–20 giây để lập chỉ mục lần đầu; các lần mở sau sẽ nhanh.
- **Flutter / Dart:**
  - Cần có `flutter` trong `PATH`. `flutter-tools.nvim` tự bật đường kẻ cây widget (`widget_guides`), nhãn đóng widget (`// Column`, `// Container`) và tự loại trừ SDK/Pub Cache khỏi phân tích để giảm RAM.
- **Chạy trên GUI [Neovide](https://neovide.dev/):**
  - Tạo thư mục `neovide` trong Roaming (Windows: `%APPDATA%\neovide\config.toml`, macOS/Linux: `~/.config/neovide/config.toml`) và chép [config.toml](https://github.com/mihkhoi/dotfiles/blob/master/neovim/config.toml) vào. Tham khảo thêm tại [Neovide Config Docs](https://neovide.dev/config-file.html).
  - Khi chạy trong Neovide, các hiệu ứng Lua (`smear-cursor`, `neoscroll`) tự động tắt để nhường cho hiệu ứng GPU mượt sẵn của Neovide.
- **Bật / tắt hiệu ứng con trỏ & cuộn mượt giống Neovide trên Terminal:**
  - Hiện tại `smear-cursor.nvim` và `neoscroll.nvim` đang đặt `enabled = false` trong [lua/plugins/init.lua](lua/plugins/init.lua) để tối ưu độ mượt tối đa khi làm đồ án. Khi nào muốn bật lại hiệu ứng kéo đuôi con trỏ và cuộn mượt, chỉ cần đổi `enabled = false` → `enabled = true` ở 2 plugin đó rồi khởi động lại Neovim.
- **Giao diện kiểu NvChad (Popup LSP, Telescope, Menu `Space`, Màu trực tiếp & Đường khối):**
  - Toàn bộ popup gợi ý (`nvim-cmp`), Telescope *(ô tìm kiếm trên cùng + tiêu đề pill tím/hồng/xanh lá)*, tài liệu docs, hover LSP và menu phím tắt `Space` đã được tách màu riêng (`bg = #191a21`, viền tím `#bd93f9`) nổi bật trên nền Dracula (`#282a36`).
  - `NvChad/nvim-colorizer.lua` tự tô màu trực tiếp cho `#hex`, `rgb()`, lớp **Tailwind** và mã màu **Flutter `0xFF...`**; `indent-blankline` bật đường tím `IblScope` làm nổi khối code đang đứng.
  - Góc phải thanh trạng thái [lua/plugins/lualine.lua](lua/plugins/lualine.lua) luôn hiện gọn 3 nhóm `utf-8 ` · `filetype` · bộ đếm lỗi file hiện tại (` 0  0`) & nút **` Problems (N)`** toàn dự án (tự đổi màu xanh lá / xanh dương / vàng / đỏ theo mức độ); click chuột trái trực tiếp để bật/tắt bảng `Trouble`.
  - Muốn đổi tông màu, chỉnh các nhóm `Cmp*`, `Telescope*`, `WhichKey*`, `Ibl*` trong [lua/plugins/init.lua](lua/plugins/init.lua); muốn đổi độ trễ menu `Space`, sửa `delay` trong [lua/plugins/which-key.lua](lua/plugins/which-key.lua).
- **Bảo vệ file lớn (`BigFileGuard`):**
  - Khi lỡ mở file nặng trên **1,5 MB** (log, bundle JS, dump SQL), [lua/config/options.lua](lua/config/options.lua) tự động tắt Treesitter, syntax và fold trên buffer đó để Neovim không bao giờ bị treo.
- **Tiện ích nhỏ tích hợp sẵn trong [lua/config/options.lua](lua/config/options.lua):**
  - Tự nhớ vị trí con trỏ của lần mở trước (`BufReadPost`) và tự nháy sáng nhẹ 150ms vùng vừa copy (`TextYankPost`).
- **Lưu ý `:checkhealth`:**
  - Bản v2 đã chuyển sang **`toggleterm.nvim`** (100% Lua), tắt `luarocks` + provider Perl/Ruby không dùng và cài sẵn parser `regex`, nên `:checkhealth` của `lazy`, `vim.lsp`, `vim.provider`, `conform`, `dap`, `noice`, `telescope`, `vim.treesitter` đều xanh ✅ (các cảnh báo tùy chọn như `Go/PHP/Ruby` trong Mason, `ast-grep`, `mini.icons`, `jsregexp`, `tree-sitter` CLI có thể bỏ qua).

---

## 8. Khắc phục lỗi thường gặp (Troubleshooting)

| Vấn đề gặp phải | Nguyên nhân & Cách xử lý nhanh |
| --- | --- |
| **Icon hiện ô vuông `□` hoặc dấu `?`** | Terminal chưa dùng Nerd Font. Cài **[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)** rồi chọn font này trong cài đặt của Terminal và mở lại Terminal. |
| **Windows báo lỗi `ExecutionPolicy` khi cài Scoop** | Chạy `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` trong PowerShell thường rồi chạy lại lệnh cài Scoop. |
| **Đã cài `rg`, `fd`, `gcc` nhưng Neovim vẫn báo không thấy** | Terminal cũ chưa nạp biến môi trường `PATH` mới. Đóng hẳn cửa sổ Terminal rồi mở lại, kiểm tra bằng `rg --version` và `gcc --version`. |
| **Mở file C++ báo đỏ `#include <bits/stdc++.h> not found`** | Chưa có MinGW GCC trong `PATH` (hoặc cài nhầm bản thiếu header). Cài bằng `scoop install gcc` hoặc WinLibs bản đầy đủ, mở lại Terminal rồi vào Neovim chạy `:LspRestart`. |
| **Lần đầu mở dự án Java / Flutter chưa thấy gợi ý code ngay** | `jdtls` và `dartls` cần khoảng **10–20 giây** ở lần mở đầu tiên để lập chỉ mục thư viện. Chờ xong các lần sau sẽ phản hồi tức thì. |
| **Bấm vào ` Problems (0)` hiện `No results for diagnostics`** | Hoàn toàn bình thường vì hiện tại không có lỗi/cảnh báo nào. Khi code có lỗi, bấm chuột trái vào ``/` Problems (N)` (hoặc `<Space>xx` / `<Space>xd`) sẽ mở/đóng bảng lỗi ngay. |
| **Quên phím tắt khi mới dùng** | Chỉ cần bấm phím **`Space`** ở Normal mode — bảng **`which-key`** sẽ hiện ngay mọi nhóm lệnh; bấm **`<Space>?`** để xem riêng phím tắt của ngôn ngữ đang mở. |
| **Cài lần đầu bị đứt mạng nên thiếu plugin / LSP / parser** | Mở lại Neovim rồi chạy lần lượt `:Lazy sync`, `:MasonToolsInstall`, `:TSUpdate`. |
