# Cấu hình Neovim v2 — Lazy.nvim (Đa nền tảng & Plug-and-Play)

Bộ cấu hình **Neovim hiện đại** chạy mượt trên **Windows / macOS / Linux**, khởi động nhanh **~45 ms**, định dạng bất đồng bộ **4 khoảng trắng (4 spaces)** không bao giờ bị timeout khi lưu, tích hợp đầy đủ **LSP, gợi ý code, highlight 35 ngôn ngữ, tìm & thay thế toàn dự án, bảng Problems bấm chuột trực tiếp, Terminal nổi và Debugger** — chỉ cần cài môi trường xong, tải về là dùng ngay cho cả học tập (C/C++ thuật toán) lẫn làm dự án/đồ án thực tế (**Rust, Go, Flutter, Java Spring Boot, Web/TypeScript/React/Vue/Svelte/Astro/Tailwind, Python, C#/.NET, PHP, Kotlin, Ruby, Zig, Swift, Docker, SQL, Bash, YAML, Markdown**).

### Điểm nổi bật chính
- **Khởi động ~45 ms**: dùng `lazy.nvim` (lazy-load toàn bộ plugin) + `vim.loader.enable()`.
- **Tự động nhận diện ngôn ngữ (Smart Auto-Detect)**: mở Neovim lần đầu, `lazy.nvim` + `Mason` + `Treesitter` tự kéo toàn bộ plugin, công cụ lõi và **35 parser highlight**. Đặc biệt, nếu máy bạn cài thêm SDK **Rust, Go, PHP, .NET/C#, Kotlin, Ruby, Zig**, Mason & LSP sẽ **tự phát hiện và tự cài đặt LSP/Formatter tương ứng** — còn ngôn ngữ nào máy không dùng thì không tải thừa gây nặng ổ cứng!
- **Thống nhất format 4 khoảng trắng (`4 spaces`)**: format bất đồng bộ bằng `conform.nvim` ngay sau khi `:w`, không treo máy hay báo timeout LSP.
- **Giao diện Dracula + tiện ích kiểu NvChad & VS Code**:
  - Bấm **`Space`** hiện ngay **menu gợi ý phím tắt `which-key`** có đủ icon theo từng nhóm (quên phím không lo).
  - **Thanh trạng thái góc phải** luôn hiện bộ đếm lỗi file hiện tại (` 0  0`) và nút **` Problems (N)`** toàn dự án tự đổi màu theo mức độ — **click chuột trái** để bật/tắt bảng `Trouble`.
  - **Tabline đánh số** (`<Space>1`..`9` nhảy thẳng tới file), **Terminal nổi** góc trên-phải kiểu Floaterm (100% Lua), tô màu trực tiếp mã `#hex` / Tailwind / Flutter `0xFF...`.

---

## Mục lục
1. [Lịch sử phiên bản (v1 vs v2)](#1-lịch-sử-phiên-bản-v1-vs-v2)
2. [Hướng dẫn cài môi trường & tất cả ngôn ngữ lập trình (Windows / macOS / Linux)](#2-hướng-dẫn-cài-môi-trường--tất-cả-ngôn-ngữ-lập-trình-windows--macos--linux)
   - [2.1. Công cụ cốt lõi (Bắt buộc cho mọi ngôn ngữ)](#21-công-cụ-cốt-lõi-bắt-buộc-cho-mọi-ngôn-ngữ)
   - [2.2. Cài đặt Nerd Font hiển thị đầy đủ Icon (Windows / macOS / Linux)](#22-cài-đặt-nerd-font-hiển-thị-đầy-đủ-icon-windows--macos--linux)
   - [2.3. Cài đặt theo từng ngôn ngữ lập trình](#23-cài-đặt-theo-từng-ngôn-ngữ-lập-trình)
   - [2.4. Kiểm tra nhanh môi trường trước khi tải cấu hình](#24-kiểm-tra-nhanh-môi-trường-trước-khi-tải-cấu-hình)
3. [Tải cấu hình Neovim về máy & chạy lần đầu (Plug & Play)](#3-tải-cấu-hình-neovim-về-máy--chạy-lần-đầu-plug--play)
4. [Cấu trúc thư mục & Danh sách đầy đủ các Plugin đang dùng](#4-cấu-trúc-thư-mục--danh-sách-đầy-đủ-các-plugin-đang-dùng)
   - [4.4. Bảng các lệnh `:` (Command) để mở & điều khiển từng Plugin](#44-bảng-các-lệnh--command-để-mở--điều-khiển-từng-plugin)
5. [LSP, Format 4 Spaces, Highlight & Debug](#5-lsp-format-4-spaces-highlight--debug)
6. [Hướng dẫn sử dụng nhanh & Bảng phím tắt đầy đủ (`<leader>` = `Space`)](#6-hướng-dẫn-sử-dụng-nhanh--bảng-phím-tắt-đầy-đủ-leader--space)
7. [Lưu ý nâng cao (C++, Java, Flutter, Neovide, Hiệu ứng & `:checkhealth`)](#7-lưu-ý-nâng-cao-c-java-flutter-neovide-hiệu-ứng--checkhealth)
8. [Khắc phục lỗi thường gặp (Troubleshooting)](#8-khắc-phục-lỗi-thường-gặp-troubleshooting)

---

## 1. Lịch sử phiên bản (v1 vs v2)

| Hạng mục | **v1 (Cũ — Packer)** | **v2 (Mới — Lazy.nvim, hiện tại)** |
| --- | --- | --- |
| **Yêu cầu Neovim** | Neovim `>= 0.9` | **Neovim `>= 0.11`** *(khuyến nghị `0.11+` hoặc `0.12`)* |
| **Plugin Manager** | `packer.nvim` *(đã ngừng bảo trì)* | **`lazy.nvim`** + `vim.loader.enable()` (lazy-load, khóa phiên bản bằng `lazy-lock.json`) |
| **Thời gian khởi động** | ~790 ms | **~45 ms** *(nhanh hơn ~17 lần)* |
| **Cấu hình LSP** | `lspconfig.*.setup()` cũ | **API native Neovim 0.11/0.12** (`vim.lsp.config` + `vim.lsp.enable` + `LspAttach`) + debounce `150ms` |
| **Format khi lưu** | `none-ls` đồng bộ *(dễ timeout trên Windows)* | **`conform.nvim`** bất đồng bộ (`format_after_save`), thống nhất **4 spaces** — `:w` phản hồi tức thì |
| **Tự cài tool máy mới** | `mason-lspconfig` + `mason-null-ls` | **`mason.nvim` + `mason-lspconfig` + `mason-tool-installer`** (tự tải nền toàn bộ LSP/Formatter/DAP) |
| **Statusline, Git & Terminal** | `vim-airline` + `vim-gitgutter` + `vim-floaterm` (Vimscript) | **`lualine.nvim`** *(Dracula + tabline đánh số + bộ đếm lỗi ` 0  0` & nút bấm ` Problems`)* + **`gitsigns.nvim`** + **`toggleterm.nvim`** *(100% Lua)* |
| **Trợ lực dự án** | Chỉ có `cmp-nvim-lsp` | Thêm **`cmp-buffer`**, **`cmp-path`**, **`cmp_luasnip`**, **`friendly-snippets`**, **`which-key`** *(đủ icon)*, **`trouble`**, **`todo-comments`**, **`persistence`** *(nhớ phiên)*, **`grug-far`** *(Find & Replace toàn dự án)*, **`flash.nvim`** *(nhảy siêu tốc)*, **`nvim-treesitter-context`** *(Sticky Scroll)*, **`nvim-treesitter-textobjects`** *(chọn/nhảy hàm & class)*, **`nvim-colorizer`** *(chỉ chạy trên file UI)*, **`nvim-surround`**, **`undofile`** *(Undo xuyên phiên)*, **`BigFileGuard`** |
| **Ngôn ngữ hỗ trợ sẵn** | Lua, C/C++, HTML/CSS/TS, Flutter | Hỗ trợ đầy đủ ngôn ngữ hiện hành: **Rust, Go, Java Spring Boot (`nvim-jdtls` + Lombok), Flutter/Dart, Web (JS/TS/React/Vue/Svelte/Astro/Tailwind), Python, C/C++, C#/.NET, PHP, Kotlin, Ruby, Zig, Swift, Bash, SQL, Docker, YAML, JSON/JSONC, XML, Markdown** (**35 parser** Treesitter + tự phát hiện SDK) |
| **Phím `<leader>` & Menu** | `\` *(mặc định)* | **`Space`** — bấm hiện menu **`which-key`** ngay (`0ms`), popup LSP/Telescope/Cmp tách nền rõ (`#191a21` + viền `#bd93f9`) |
| **Đa nền tảng** | Đường dẫn cố định Windows | Tự nhận diện **Windows / macOS / Linux** *(0 đường dẫn cá nhân cố định)* |

---

## 2. Hướng dẫn cài môi trường & tất cả ngôn ngữ lập trình (Windows / macOS / Linux)

> **Cách đọc phần này rất đơn giản:**
> 1. Cài **Mục 2.1 (Công cụ cốt lõi)** và **Mục 2.2 (Nerd Font)** — bắt buộc cho mọi máy.
> 2. Ở **Mục 2.3**, bạn code ngôn ngữ nào thì mở đúng mục ngôn ngữ đó và chạy lệnh cho hệ điều hành của bạn *(không cần cài ngôn ngữ bạn không dùng)*.
> 3. **Luôn đóng và mở lại cửa sổ Terminal sau khi cài xong** để hệ điều hành nạp biến môi trường `PATH` và font mới!

---

### 2.1. Công cụ cốt lõi (Bắt buộc cho mọi ngôn ngữ)

Gồm: **Neovim `>= 0.11`**, **Git**, **ripgrep (`rg`)** & **fd** *(cho Telescope tìm file/tìm chữ)*, **trình biên dịch C (`gcc`/`clang`)** *(để Treesitter biên dịch 35 parser highlight)* và **Node.js** *(chạy hầu hết LSP Web/YAML/JSON/Docker/Python)*.

#### A. Windows (10 / 11)
Khuyến nghị dùng **[Scoop](https://scoop.sh/)** (không cần quyền Admin, tự cấu hình `PATH` gọn sạch) hoặc **Winget** (có sẵn trên Windows 10/11):

1. **Cài Scoop** *(mở PowerShell thường)*:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```
2. **Cài bộ công cụ lõi bằng 1 lệnh**:
   ```powershell
   scoop install neovim git nodejs-lts python gcc ripgrep fd
   ```
   <details>
   <summary>Hoặc cài bằng Winget (nếu không muốn dùng Scoop) / Tải thủ công từ trang chủ</summary>

   ```powershell
   winget install Neovim.Neovim Git.Git OpenJS.NodeJS.LTS Python.Python.3.12 BurntSushi.ripgrep.MSVC sharkdp.fd BrechtSanders.WinLibs.POSIX.UCRT
   ```
   Link tải thủ công từng phần mềm:
   - [Neovim Releases](https://github.com/neovim/neovim/releases) *(chọn `nvim-win64.msi`)*
   - [Git for Windows](https://git-scm.com/downloads/win)
   - [Node.js LTS](https://nodejs.org/en/download)
   - [Python 3](https://www.python.org/downloads/) *(nhớ tick **Add python.exe to PATH** khi cài)*
   - [WinLibs MinGW-w64 GCC](https://winlibs.com/) *(chọn bản UCRT **không có** chữ `without`)*
   </details>
3. **Đóng rồi mở lại PowerShell / Windows Terminal**, sau đó cài 2 provider tùy chọn *(giúp `:checkhealth vim.provider` xanh 100%)*:
   ```powershell
   npm install -g neovim
   pip install pynvim
   ```
   *(Bước cài & chọn **Nerd Font** nằm chi tiết ngay ở [Mục 2.2](#22-cài-đặt-nerd-font-hiển-thị-đầy-đủ-icon-windows--macos--linux) bên dưới.)*

#### B. macOS (Apple Silicon M1/M2/M3/M4 & Intel)
1. **Cài [Homebrew](https://brew.sh/)** *(nếu máy chưa có)*:
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```
2. **Cài toàn bộ công cụ lõi + Xcode Command Line Tools**:
   ```bash
   xcode-select --install
   brew install neovim git node python ripgrep fd
   ```
3. **Provider tùy chọn**:
   ```bash
   npm install -g neovim
   pip3 install pynvim
   ```

#### C. Linux (Ubuntu / Debian & Arch Linux)
- **Ubuntu / Debian** *(Lưu ý: `apt install neovim` trên Ubuntu cũ thường là bản `< 0.11`, nên tải bản chính thức từ GitHub Releases)*:
  ```bash
  sudo apt update
  sudo apt install -y git curl unzip build-essential python3 python3-pip python3-venv ripgrep fd-find

  # Tạo lệnh `fd` (vì Ubuntu đặt tên mặc định là `fdfind`)
  mkdir -p ~/.local/bin
  ln -sf "$(which fdfind)" ~/.local/bin/fd

  # Cài Node.js LTS (v22) qua NodeSource
  curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
  sudo apt install -y nodejs

  # Cài Neovim mới nhất (x86_64)
  curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
  sudo rm -rf /opt/nvim-linux-x86_64
  sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
  echo 'export PATH="$PATH:/opt/nvim-linux-x86_64/bin:$HOME/.local/bin"' >> ~/.bashrc
  source ~/.bashrc
  ```
- **Arch Linux / Manjaro / EndeavourOS**:
  ```bash
  sudo pacman -S --needed neovim git base-devel nodejs npm python python-pip ripgrep fd
  ```
- **Provider tùy chọn**:
  ```bash
  sudo npm install -g neovim
  pip3 install --user pynvim   # hoặc dùng python3 -m pipx / venv nếu Ubuntu 24.04 bật PEP 668
  ```

---

### 2.2. Cài đặt Nerd Font hiển thị đầy đủ Icon (Windows / macOS / Linux)

> **Tại sao bắt buộc cài Nerd Font?** Toàn bộ icon cây thư mục, logo ngôn ngữ, thanh trạng thái, menu `Space` (`which-key`) và popup gợi ý đều nằm trong **Nerd Font** *(khuyến nghị **JetBrainsMono Nerd Font bản v3 mới nhất** — không cần cài thêm FontAwesome hay bộ icon nào khác)*. Cấu hình cũng đã tự ghi đè các icon phổ biến để tương thích cả máy đang dùng Nerd Font bản cũ.

#### A. Windows (10 / 11)
- **Cách 1 — Cài nhanh bằng Scoop *(khuyến nghị, luôn lấy bản v3 mới nhất)*:**
  ```powershell
  scoop bucket add nerd-fonts
  scoop install JetBrainsMono-NF
  ```
- **Cách 2 — Tải thủ công từ trang chủ:**
  1. Tải file `JetBrainsMono.zip` tại **[nerdfonts.com/font-downloads](https://www.nerdfonts.com/font-downloads)** *(hoặc link trực tiếp [GitHub Nerd Fonts Releases](https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip))*.
  2. Giải nén thư mục vừa tải → nhấn `Ctrl + A` chọn toàn bộ file `.ttf` → chuột phải → **Install** *(hoặc **Install for all users**)*.
- **Bước bắt buộc — Chọn font trong Terminal:**
  - **Windows Terminal:** bấm `Ctrl + ,` *(Settings)* → **Profiles** → **Defaults** → **Appearance** → **Font face** → chọn **`JetBrainsMono Nerd Font`** *(hoặc `JetBrainsMono NF`)* → bấm **Save** → đóng mở lại Terminal.
  - Tham khảo cấu hình giao diện Terminal đẹp tại: [mihkhoi/dotfiles/terminal](https://github.com/mihkhoi/dotfiles/tree/master/terminal).

#### B. macOS (Apple Silicon & Intel)
- **Cách 1 — Cài 1 dòng bằng Homebrew *(khuyến nghị)*:**
  ```bash
  brew install --cask font-jetbrains-mono-nerd-font
  ```
- **Cách 2 — Tải thủ công:** tải `JetBrainsMono.zip` tại [nerdfonts.com/font-downloads](https://www.nerdfonts.com/font-downloads) → giải nén → mở ứng dụng **Font Book** → kéo thả các file `.ttf` vào.
- **Bước bắt buộc — Chọn font trong Terminal:**
  - **iTerm2:** `Cmd + ,` → **Profiles** → **Text** → **Font** → chọn **`JetBrainsMono Nerd Font`**.
  - **Terminal.app:** `Cmd + ,` → **Profiles** → **Text** → **Font → Change...** → chọn **`JetBrainsMono Nerd Font`**.
  - **WezTerm / Kitty / Ghostty:** khai báo `JetBrainsMono Nerd Font` trong file config của terminal rồi mở lại cửa sổ.

#### C. Linux (Ubuntu / Debian / Fedora / Arch)
- **Arch Linux / Manjaro / EndeavourOS:**
  ```bash
  sudo pacman -S --needed ttf-jetbrains-mono-nerd
  ```
- **Ubuntu / Debian / Fedora / mọi distro Linux *(copy chạy 4 dòng — tự tải bản mới nhất)*:**
  ```bash
  mkdir -p ~/.local/share/fonts/JetBrainsMono
  curl -fLo /tmp/JetBrainsMono.tar.xz https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
  tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/JetBrainsMono
  fc-cache -fv && rm -f /tmp/JetBrainsMono.tar.xz
  ```
- **Kiểm tra hệ thống đã nhận font chưa:**
  ```bash
  fc-list | grep -i "JetBrainsMono"
  ```
- **Bước bắt buộc — Chọn font trong Terminal:**
  - **GNOME Terminal / Konsole:** mở **Preferences / Edit Current Profile** → **Appearance / Text** → chọn **`JetBrainsMono Nerd Font`** rồi mở lại Terminal.
  - **Kitty / Alacritty / WezTerm / Ghostty:** đặt `font_family JetBrainsMono Nerd Font` trong file cấu hình tương ứng.

---

### 2.3. Cài đặt theo từng ngôn ngữ lập trình

> **Cơ chế thông minh:** Bạn code ngôn ngữ nào chỉ cần cài đúng SDK ngôn ngữ đó theo bảng dưới rồi mở lại Neovim — **`Mason` và `lsp.lua` sẽ tự phát hiện SDK trong `PATH` và tự cài LSP + Formatter tương ứng** *(không tải thừa ngôn ngữ bạn không dùng để giữ máy nhẹ)*.

#### A. C / C++ *(LSP `clangd` · Format `clang-format` 4 space · Debug `codelldb` · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install gcc` *(đã gồm trong Mục 2.1)* — hoặc tải [WinLibs MinGW-w64](https://winlibs.com/) *(bản UCRT đầy đủ có sẵn `g++` + `<bits/stdc++.h>` + `clangd.exe`)* |
| **macOS** | `xcode-select --install` *(có sẵn `clang`/`clang++`)* — muốn dùng GNU `g++` cho `<bits/stdc++.h>`: `brew install gcc` |
| **Ubuntu / Debian** | `sudo apt install -y build-essential clang gdb` |
| **Arch Linux** | `sudo pacman -S --needed base-devel clang gdb` |
- **Kiểm tra:** `gcc --version` và `g++ --version`.

#### B. Rust *(LSP `rust_analyzer` + Clippy · Format `rustfmt` 4 space · Debug `codelldb` · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | Tải **[rustup-init.exe](https://rustup.rs/)** *(hoặc `winget install Rustlang.Rustup` / `scoop install rustup`)* → cài thêm [Visual Studio Build Tools (C++ workload)](https://visualstudio.microsoft.com/visual-cpp-build-tools/) nếu dùng toolchain MSVC |
| **macOS** | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` *(hoặc `brew install rustup && rustup-init`)* |
| **Ubuntu / Debian** | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` rồi `source "$HOME/.cargo/env"` |
| **Arch Linux** | `sudo pacman -S --needed rustup && rustup default stable` |
- **Cài thêm thành phần chuẩn** *(chạy chung mọi HĐH sau khi cài `rustup`)*:
  ```bash
  rustup component add clippy rustfmt
  ```
- **Kiểm tra:** `rustc --version`, `cargo --version`, `rustfmt --version`. *(Mở lại Neovim, Mason tự cài `rust-analyzer` khi thấy `cargo`!)*

#### C. Go — Golang *(LSP `gopls` + staticcheck · Format `gofumpt`/`gofmt` · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install go` *(hoặc `winget install GoLang.Go` / tải bộ cài MSI tại [go.dev/dl](https://go.dev/dl/))* |
| **macOS** | `brew install go` |
| **Ubuntu / Debian** | `sudo snap install go --classic` *(khuyến nghị bản mới)* hoặc tải `.tar.gz` tại [go.dev/dl](https://go.dev/dl/) |
| **Arch Linux** | `sudo pacman -S --needed go` |
- **Kiểm tra:** `go version`. *(Mở lại Neovim, Mason tự cài `gopls` & `gofumpt` khi thấy `go`!)*

#### D. Java & Spring Boot *(LSP `nvim-jdtls` + `lombok.jar` tự nạp · Format 4 space · Maven / Gradle)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows (Scoop)** | `scoop bucket add java` rồi `scoop install temurin21-jdk maven` *(có thể thêm `temurin17-jdk`, `gradle`)* |
| **Windows (Winget / Web)** | `winget install EclipseAdoptium.Temurin.21.JDK Apache.Maven` — hoặc tải [Adoptium Temurin](https://adoptium.net/) & [Apache Maven](https://maven.apache.org/download.cgi) |
| **macOS** | `brew install --cask temurin@21 && brew install maven gradle` |
| **Ubuntu / Debian** | `sudo apt install -y openjdk-21-jdk maven gradle` |
| **Arch Linux** | `sudo pacman -S --needed jdk21-openjdk maven gradle` |
- **Kiểm tra:** `java -version`, `javac -version`, `mvn -v`. *([lua/plugins/jdtls.lua](lua/plugins/jdtls.lua) tự quét tất cả JDK trên máy và tự nạp `lombok.jar`.)*

#### E. Flutter & Dart *(Plugin `flutter-tools.nvim` · LSP `dartls` · Format `dart_format` · Hot Reload)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | Tải SDK từ [docs.flutter.dev (Windows)](https://docs.flutter.dev/get-started/install/windows/mobile) *(hoặc `scoop install flutter`)* → giải nén vào `C:\src\flutter` → thêm `C:\src\flutter\bin` vào `PATH` → cài thêm [Android Studio](https://developer.android.com/studio) nếu build Android |
| **macOS** | `brew install --cask flutter` → cài **Xcode** *(App Store)* và/hoặc **Android Studio** |
| **Ubuntu / Debian** | `sudo snap install flutter --classic` *(hoặc tải `.tar.xz` tại [docs.flutter.dev (Linux)](https://docs.flutter.dev/get-started/install/linux/android) và thêm `flutter/bin` vào `PATH`)* |
| **Arch Linux** | `yay -S flutter` *(AUR)* hoặc tải `.tar.xz` từ trang chủ Flutter |
- **Kiểm tra:** `flutter doctor`, `flutter --version`, `dart --version`.

#### F. Web — JavaScript / TypeScript / React / Vue / Svelte / Astro / HTML / CSS / Tailwind CSS
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install nodejs-lts` *(hoặc `winget install OpenJS.NodeJS.LTS` / tải [nodejs.org](https://nodejs.org/))* |
| **macOS** | `brew install node` |
| **Ubuntu / Debian** | `curl -fsSL https://deb.nodesource.com/setup_22.x \| sudo -E bash - && sudo apt install -y nodejs` *(hoặc dùng [nvm](https://github.com/nvm-sh/nvm))* |
| **Arch Linux** | `sudo pacman -S --needed nodejs npm` |
- **Kiểm tra:** `node -v` và `npm -v`.
- **Mặc định bật sẵn:** `ts_ls`, `html`, `cssls`, `tailwindcss`, `prettier` (4 spaces).
- **Nếu code thêm Vue / Svelte / Astro:** chạy 1 lệnh trong Neovim (cấu hình đã nối sẵn LSP + Prettier + Treesitter):
  ```vim
  :MasonInstall vue-language-server svelte-language-server astro-language-server
  ```

#### G. Python *(LSP `pyright` · Format & sắp xếp import `ruff` 4 space · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install python` *(hoặc `winget install Python.Python.3.12` / tải [python.org](https://www.python.org/downloads/) và tick **Add python.exe to PATH**)* |
| **macOS** | `brew install python` |
| **Ubuntu / Debian** | `sudo apt install -y python3 python3-pip python3-venv` |
| **Arch Linux** | `sudo pacman -S --needed python python-pip` |
- **Kiểm tra:** `python --version` *(Windows)* hoặc `python3 --version` *(macOS/Linux)*.

#### H. C# & .NET *(LSP `omnisharp` · Format `csharpier` 4 space)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `winget install Microsoft.DotNet.SDK.9` *(hoặc `scoop install dotnet-sdk` / tải [dotnet.microsoft.com](https://dotnet.microsoft.com/download))* |
| **macOS** | `brew install --cask dotnet-sdk` |
| **Ubuntu / Debian** | `sudo apt install -y dotnet-sdk-8.0` *(hoặc theo hướng dẫn [Microsoft Learn](https://learn.microsoft.com/dotnet/core/install/linux-ubuntu))* |
| **Arch Linux** | `sudo pacman -S --needed dotnet-sdk` |
- **Kiểm tra:** `dotnet --version`. *(Mở lại Neovim, Mason tự cài `omnisharp` & `csharpier` khi thấy `dotnet`!)*

#### I. PHP & Laravel *(LSP `intelephense` · Format `php-cs-fixer` 4 space · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install php composer` *(hoặc dùng PHP trong [XAMPP](https://www.apachefriends.org/) / [Laragon](https://laragon.org/) rồi thêm vào `PATH`)* |
| **macOS** | `brew install php composer` |
| **Ubuntu / Debian** | `sudo apt install -y php php-cli php-mbstring php-xml composer` |
| **Arch Linux** | `sudo pacman -S --needed php composer` |
- **Kiểm tra:** `php -v` và `composer --version`. *(Mở lại Neovim, Mason tự cài `intelephense` & `php-cs-fixer`!)*

#### J. Kotlin *(LSP `kotlin-language-server` · Format `ktlint` 4 space)*
*(Yêu cầu đã cài JDK ở mục D)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install kotlin` *(hoặc tải [GitHub Kotlin Releases](https://github.com/JetBrains/kotlin/releases) rồi thêm `kotlinc\bin` vào `PATH`)* |
| **macOS** | `brew install kotlin` |
| **Ubuntu / Debian** | `sudo snap install kotlin --classic` *(hoặc qua [SDKMAN](https://sdkman.io/): `sdk install kotlin`)* |
| **Arch Linux** | `sudo pacman -S --needed kotlin` |
- **Kiểm tra:** `kotlinc -version`. *(Mở lại Neovim, Mason tự cài `kotlin-language-server` & `ktlint`!)*

#### K. Ruby & Rails *(LSP `ruby_lsp` · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `winget install RubyInstallerTeam.RubyWithDevKit.3.3` *(hoặc tải [rubyinstaller.org](https://rubyinstaller.org/) / `scoop install ruby`)* |
| **macOS** | `brew install ruby` *(thêm `$(brew --prefix ruby)/bin` vào `PATH`)* |
| **Ubuntu / Debian** | `sudo apt install -y ruby-full` |
| **Arch Linux** | `sudo pacman -S --needed ruby` |
- **Kiểm tra:** `ruby -v` và `gem -v`. *(Mở lại Neovim, Mason tự cài `ruby-lsp`!)*

#### L. Zig *(LSP `zls` · Format `zigfmt` 4 space · Chạy nhanh `<A-1>`/`<A-2>`)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **Windows** | `scoop install zig` *(hoặc `winget install zig.zig` / tải [ziglang.org/download](https://ziglang.org/download/))* |
| **macOS** | `brew install zig` |
| **Ubuntu / Debian** | `sudo snap install zig --classic --beta` *(hoặc tải `.tar.xz` tại [ziglang.org](https://ziglang.org/download/))* |
| **Arch Linux** | `sudo pacman -S --needed zig` |
- **Kiểm tra:** `zig version`. *(Mở lại Neovim, Mason tự cài `zls`!)*

#### M. Swift *(LSP `sourcekit-lsp` đi kèm Swift/Xcode)*
| Hệ điều hành | Lệnh / Link cài đặt |
| --- | --- |
| **macOS** | Cài **Xcode** từ App Store hoặc `xcode-select --install` *(đã tích hợp sẵn `swift` và `sourcekit-lsp`)* |
| **Windows / Linux** | Cài theo hướng dẫn chính thức tại [swift.org/install](https://www.swift.org/install/) *(khi có `sourcekit-lsp` trong `PATH`, Neovim tự bật `sourcekit`)* |
- **Kiểm tra:** `swift --version` và `sourcekit-lsp --help`.

#### N. Lua, Bash/Shell, SQL, Docker, YAML, JSON/JSONC, XML, Markdown
- **Lua (`lua_ls`, `stylua`), Bash/Shell (`bashls`, `shfmt` 4 space), SQL (`sql-formatter` 4 space), YAML (`yamlls`), JSON/JSONC (`jsonls`), Markdown (`marksman`), Dockerfile (`dockerls`), XML (Treesitter)**: đã **hoạt động tự động 100%** sau khi cài Mục 2.1 (Node.js + Mason), không cần cài thêm SDK nào khác!
- Nếu cần chạy container thực tế, cài thêm **[Docker Desktop](https://www.docker.com/products/docker-desktop/)** *(Windows / macOS)* hoặc `sudo apt install -y docker.io docker-compose-v2` *(Ubuntu)* / `sudo pacman -S docker docker-compose` *(Arch)*.

---

### 2.4. Kiểm tra nhanh môi trường trước khi tải cấu hình

Đóng mở lại Terminal rồi chạy kiểm tra nhanh những công cụ bạn đã cài:
```bash
nvim --version      # Bắt buộc >= 0.11.0
git --version
rg --version
fd --version
node --version
python --version    # hoặc python3 --version trên macOS/Linux
gcc --version       # hoặc clang --version
# Các ngôn ngữ bổ sung (chỉ kiểm tra ngôn ngữ bạn đã cài):
rustc --version     # Rust
go version          # Go
java -version       # Java / Spring Boot
flutter --version   # Flutter / Dart
dotnet --version    # C# / .NET
php -v              # PHP
kotlinc -version    # Kotlin
ruby -v             # Ruby
zig version         # Zig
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

### Bước 2: Tải cấu hình vào đúng thư mục Neovim

| Hệ điều hành | Đường dẫn cấu hình *(file `init.lua` phải nằm trực tiếp bên trong thư mục này)* |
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
  1. Vào [github.com/mihkhoi/dotfiles](https://github.com/mihkhoi/dotfiles) → bấm nút xanh **Code** → **Download ZIP** rồi giải nén.
  2. Mở `dotfiles-master/neovim new version/` → **chép nguyên thư mục `nvim`** vào `%LOCALAPPDATA%\` *(Windows)* hoặc `~/.config/` *(macOS/Linux)* sao cho tồn tại đúng file `%LOCALAPPDATA%\nvim\init.lua` hoặc `~/.config/nvim/init.lua` *(tránh lồng 2 lớp `nvim/nvim/init.lua`)*.

### Bước 3: Mở Neovim lần đầu — Tự động cài mọi thứ!
```bash
nvim
```
Chờ khoảng **1–3 phút** ở lần mở đầu tiên *(mọi thứ hoàn toàn tự động)*:
1. **`lazy.nvim`** tự tải và cài toàn bộ plugin đúng phiên bản trong `lazy-lock.json`.
2. Mở thử 1 file bất kỳ (hoặc đợi ~3 giây) → **`Mason`** tự tải nền toàn bộ LSP, Formatter và Debugger *(gõ `:Mason` để xem tiến độ)*.
3. **`nvim-treesitter`** tự biên dịch đủ **35 parser** highlight code bằng `gcc`/`clang`.
4. Sau khi cài xong, gõ `:qa` thoát Neovim rồi **mở lại một lần**; gõ `:checkhealth` để kiểm tra sức khỏe toàn hệ thống.

### Bước 4: Mở dự án để code hằng ngày *(và cách quay về bản cũ)*
```bash
cd /duong/dan/toi/du-an-cua-ban
nvim .
```
*(Mở từ thư mục gốc dự án giúp cây thư mục `NvimTree`, tìm kiếm `Telescope`, Git và LSP nhận đúng root project.)*

- **Muốn gỡ bỏ & khôi phục cấu hình cũ ở Bước 1:** xóa thư mục `nvim` & `nvim-data` *(Windows)* hoặc `~/.config/nvim` & `~/.local/share/nvim` *(macOS/Linux)* rồi đổi tên các thư mục `.bak` trở lại.

---

## 4. Cấu trúc thư mục & Danh sách đầy đủ các Plugin đang dùng

### 4.1. Cấu trúc thư mục cấu hình
```text
nvim/
├── init.lua                         # Điểm vào: bật vim.loader, đặt <leader> = Space, nạp config & plugins
├── lazy-lock.json                   # Khóa phiên bản plugin giúp cài trên mọi máy đều giống hệt nhau
├── lua/
│   ├── config/
│   │   ├── options.lua              # Tùy chọn cơ bản, PATH Mason, thụt lề 4 space, BigFileGuard, nhớ con trỏ
│   │   ├── keymaps.lua              # Phím tắt chung (cửa sổ, buffer, LSP, DAP, biên dịch chạy nhanh)
│   │   ├── command.lua              # Lệnh biên dịch & chạy file đa nền tảng (<A-1>, <A-2>)
│   │   └── format/                  # Quy tắc format dùng chung (.prettierrc, .clang-format)
│   └── plugins/
│       ├── init.lua                 # Khai báo toàn bộ plugin lazy.nvim + bảng màu Dracula/NvChad
│       ├── lsp.lua & mason.lua      # Cấu hình LSP (Neovim 0.11/0.12 API) & tự cài tool qua Mason
│       ├── conform.lua              # Format bất đồng bộ 4 spaces khi lưu (không timeout)
│       ├── jdtls.lua & flutter.lua  # Cấu hình chuyên sâu cho Java Spring Boot & Flutter/Dart
│       ├── cmp.lua & treesitter.lua # Gợi ý code thông minh + 35 parser highlight
│       ├── lualine.lua              # Thanh trạng thái (lỗi + nút Problems bên phải) & Tabline đánh số
│       ├── toggleterm.lua           # Terminal nổi góc trên-phải kiểu Floaterm (100% Lua)
│       ├── which-key.lua            # Menu gợi ý phím tắt hiện ngay khi bấm Space (đầy đủ icon)
│       └── telescope.lua, git.lua, nvim-tree.lua, noice.lua, dap.lua, alpha-nvim.lua...
└── README.md                        # Tài liệu hướng dẫn này
```

### 4.2. Danh sách toàn bộ Plugin đang sử dụng

#### A. Quản lý Plugin & Tốc độ
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [folke/lazy.nvim](https://github.com/folke/lazy.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Trình quản lý plugin thế hệ mới, hỗ trợ lazy-load và `lazy-lock.json` giữ tốc độ mở ~45 ms |

#### B. Giao diện, Theme, Icon & Thông báo
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [dracula/vim](https://github.com/dracula/vim) *(+ [onedark.vim](https://github.com/joshdick/onedark.vim))* | [lua/plugins/init.lua](lua/plugins/init.lua) | Giao diện Dracula chủ đạo, tùy biến thêm màu popup LSP/Cmp/Telescope/WhichKey tách nền rõ kiểu NvChad |
| [nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | [lua/plugins/init.lua](lua/plugins/init.lua) | Hiển thị bộ icon cho từng loại file/ngôn ngữ trong cây thư mục, tabline và Telescope |
| [goolord/alpha-nvim](https://github.com/goolord/alpha-nvim) | [lua/plugins/alpha-nvim.lua](lua/plugins/alpha-nvim.lua) | Màn hình chào Dashboard khi mở `nvim` với các phím mở nhanh dự án, file gần đây, khôi phục phiên |
| [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | [lua/plugins/lualine.lua](lua/plugins/lualine.lua) | Thanh trạng thái dưới cùng (góc phải hiện `utf-8 ` · ngôn ngữ · lỗi ` 0  0` & nút bấm ` Problems`) + thanh Tabline đánh số buffer |
| [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | [lua/plugins/indent-blank-line.lua](lua/plugins/indent-blank-line.lua) | Kẻ đường gióng thụt lề và tô tím (`IblScope`) làm nổi bật khối code đang đặt con trỏ |
| [NvChad/nvim-colorizer.lua](https://github.com/NvChad/nvim-colorizer.lua) | [lua/plugins/init.lua](lua/plugins/init.lua) | Tô màu nền trực tiếp cho `#hex`, `rgb()`, `hsl()`, class **Tailwind** *(file Web)* và **Flutter `0xFF...`** *(chỉ kích hoạt đúng file UI để tránh giật khi gõ Java/C++/Python)* |
| [nvim-treesitter/nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | [lua/plugins/init.lua](lua/plugins/init.lua) | Dính tiêu đề hàm / class / Widget Flutter đang bao quanh con trỏ ở 2–3 dòng trên cùng khi cuộn file dài *(giống Sticky Scroll VS Code)* |
| [folke/noice.nvim](https://github.com/folke/noice.nvim) *(+ `nui.nvim`, `nvim-notify`)* | [lua/plugins/noice.lua](lua/plugins/noice.lua) | Đưa thanh gõ lệnh `:`, tìm kiếm `/` và thông báo toast lên giao diện nổi gọn đẹp |
| [sphamba/smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim) & [karb94/neoscroll.nvim](https://github.com/karb94/neoscroll.nvim) | [lua/plugins/smear_cursor.lua](lua/plugins/smear_cursor.lua) / [neoscroll.lua](lua/plugins/neoscroll.lua) | Hiệu ứng kéo đuôi con trỏ & cuộn mượt kiểu Neovide *(đang đặt `enabled = false` để tối ưu độ mượt; bật lại 1 dòng khi thích)* |

#### C. Cây thư mục, Tìm kiếm & Quản lý phiên
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [nvim-tree/nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | [lua/plugins/nvim-tree.lua](lua/plugins/nvim-tree.lua) | Cây thư mục dự án bên trái giống Sidebar của VS Code, hiện trạng thái Git & lỗi trên từng file |
| [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) *(+ `plenary.nvim`)* | [lua/plugins/telescope.lua](lua/plugins/telescope.lua) | Tìm file (`fd`), tìm chữ toàn dự án (`rg`), tìm buffer, file gần đây, hàm/class cực nhanh với giao diện pill NvChad |
| [MagicDuck/grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Tìm & thay thế hàng loạt trên toàn dự án hoặc file hiện tại *(giống `Ctrl + Shift + H` của VS Code)* |
| [folke/persistence.nvim](https://github.com/folke/persistence.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Tự lưu lại danh sách tab đang code dở theo từng thư mục dự án để mở lại trong 1 phím |
| [folke/which-key.nvim](https://github.com/folke/which-key.nvim) | [lua/plugins/which-key.lua](lua/plugins/which-key.lua) | Bảng hướng dẫn phím tắt tương tác hiện ngay khi bấm `Space`, có đầy đủ icon màu sắc cho mọi nhóm lệnh |
| [folke/flash.nvim](https://github.com/folke/flash.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Nhảy tức thì tới bất kỳ từ nào đang hiện trên màn hình chỉ với `s` + 2 ký tự *(lazy-load theo phím, 0ms khởi động)* |

#### D. LSP, Tự động hoàn thành, Highlight & Format
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [williamboman/mason.nvim](https://github.com/williamboman/mason.nvim) *(+ `mason-lspconfig`, `mason-tool-installer`)* | [lua/plugins/mason.lua](lua/plugins/mason.lua) | Kho công cụ tự động tải & cập nhật toàn bộ LSP Server, Formatter và Debugger |
| [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | [lua/plugins/lsp.lua](lua/plugins/lsp.lua) | Kết hợp API native Neovim 0.11/0.12 để chạy thông minh: nhảy định nghĩa, đổi tên biến, sửa lỗi nhanh, soi tài liệu |
| [mfussenegger/nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls) | [lua/plugins/jdtls.lua](lua/plugins/jdtls.lua) | Môi trường LSP đầy đủ cho **Java / Spring Boot / Maven / Gradle / Lombok**, tự tách workspace theo từng project |
| [akinsho/flutter-tools.nvim](https://github.com/akinsho/flutter-tools.nvim) | [lua/plugins/flutter.lua](lua/plugins/flutter.lua) | Hỗ trợ chuyên sâu **Flutter / Dart**: `dartls`, đường kẻ cây widget (`widget_guides`), nhãn đóng widget, Hot Reload/Restart |
| [stevearc/conform.nvim](https://github.com/stevearc/conform.nvim) | [lua/plugins/conform.lua](lua/plugins/conform.lua) | Tự động format code bất đồng bộ khi lưu (chuẩn 4 spaces), hết sạch lỗi timeout |
| [hrsh7th/nvim-cmp](https://github.com/hrsh7th/nvim-cmp) *(+ `cmp-nvim-lsp`, `cmp-buffer`, `cmp-path`, `cmp_luasnip`, `LuaSnip`, `friendly-snippets`, `lspkind`)* | [lua/plugins/cmp.lua](lua/plugins/cmp.lua) & [lsp-kind.lua](lua/plugins/lsp-kind.lua) | Gợi ý code thông minh từ LSP + chữ trong file + đường dẫn + kho snippet sẵn cho Flutter/Java/Python/JS/C++ kèm icon từng kiểu |
| [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) *(+ [textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects))* | [lua/plugins/treesitter.lua](lua/plugins/treesitter.lua) | Phân tích cây cú pháp, tô màu code cho **35 ngôn ngữ** và chọn/xóa/nhảy nhanh theo hàm, class, tham số (`af`/`ac`/`]f`/`]c`) |

#### E. Báo lỗi trực quan & Chỉnh sửa nhanh
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [rachartier/tiny-inline-diagnostic.nvim](https://github.com/rachartier/tiny-inline-diagnostic.nvim) | [lua/plugins/tiny-inline-diagnostic.lua](lua/plugins/tiny-inline-diagnostic.lua) | Hiện khung thông báo lỗi gọn đẹp, dễ đọc ngay cuối dòng code đang đặt con trỏ |
| [folke/trouble.nvim](https://github.com/folke/trouble.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Bảng **Problems** tập trung toàn dự án hoặc file hiện tại *(mở bằng phím tắt hoặc click chuột dưới thanh trạng thái)* |
| [folke/todo-comments.nvim](https://github.com/folke/todo-comments.nvim) | [lua/plugins/init.lua](lua/plugins/init.lua) | Làm nổi bật `TODO:`, `FIXME:`, `NOTE:`, `HACK:` trong code và tìm tất cả chúng qua Telescope |
| [windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs) & [windwp/nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) | [lua/plugins/auto-pairs.lua](lua/plugins/auto-pairs.lua) | Tự động đóng cặp ngoặc `()`, `{}`, `[]`, `""` và tự đóng/đổi tên cặp thẻ HTML / JSX / TSX |
| [kylechui/nvim-surround](https://github.com/kylechui/nvim-surround) | [lua/plugins/init.lua](lua/plugins/init.lua) | Bọc (`ys`), đổi (`cs`) hoặc xóa (`ds`) nhanh dấu ngoặc & dấu nháy quanh từ hoặc đoạn code |

#### F. Git, Terminal nổi & Debug
| Plugin | File cấu hình | Chức năng |
| --- | --- | --- |
| [lewis6991/gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | [lua/plugins/git.lua](lua/plugins/git.lua) | Hiện vạch màu thêm/sửa/xóa ở lề trái, xem nhanh diff từng đoạn (`Preview Hunk`), hoàn tác hunk, xem Git Blame cuối dòng |
| [tpope/vim-fugitive](https://github.com/tpope/vim-fugitive) *(+ `vim-rhubarb`)* & [samoshkin/vim-mergetool](https://github.com/samoshkin/vim-mergetool) | [lua/plugins/init.lua](lua/plugins/init.lua) | Chạy đầy đủ lệnh `:Git` ngay trong Neovim và xử lý xung đột merge trực quan |
| [akinsho/toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | [lua/plugins/toggleterm.lua](lua/plugins/toggleterm.lua) | Terminal nổi góc trên-phải (70%×70%) giao diện giống Floaterm 100% Lua, hỗ trợ mở nhiều terminal song song & mở Git Log đồ thị |
| [mfussenegger/nvim-dap](https://github.com/mfussenegger/nvim-dap) *(+ `nvim-dap-ui`, `nvim-nio`, `mason-nvim-dap`)* | [lua/plugins/dap.lua](lua/plugins/dap.lua) | Trình gỡ lỗi Debug hoàn chỉnh với giao diện xem biến, stack, breakpoint (cài sẵn `codelldb` cho C/C++/Rust) |

### 4.3. Quản lý & thêm plugin với `lazy.nvim`
```vim
:Lazy          " Mở giao diện quản lý plugin (xem trạng thái, thời gian nạp từng plugin)
:Lazy sync     " Cài plugin mới, xóa plugin đã bỏ và cập nhật
:Lazy install  " Chỉ cài các plugin còn thiếu
:Lazy update   " Cập nhật toàn bộ plugin (cập nhật lazy-lock.json)
:Lazy clean    " Xóa các plugin không còn khai báo
:Lazy restore  " Khôi phục chính xác phiên bản plugin theo lazy-lock.json
:Lazy profile  " Đo chi tiết thời gian khởi động của từng plugin
```
**Muốn thêm plugin mới:** khai báo vào [lua/plugins/init.lua](lua/plugins/init.lua) *(nên gắn `event`, `ft`, `cmd` hoặc `keys` để giữ tốc độ mở ~45 ms)* → tạo file cấu hình trong `lua/plugins/<ten-plugin>.lua` → mở lại Neovim hoặc chạy `:Lazy sync`.

### 4.4. Bảng các lệnh `:` (Command) để mở & điều khiển từng Plugin

> **Dành cho người mới:** Trong Neovim, ở chế độ **`Normal`** *(bấm `Esc` trước nếu đang gõ chữ)*, bạn chỉ cần gõ dấu **`:`** + tên lệnh bên dưới rồi bấm **`Enter`** để mở giao diện hoặc điều khiển trực tiếp từng plugin *(giống như gõ `:Mason` để mở kho cài LSP)*.

| Plugin / Tính năng | Lệnh `:` thường dùng | Phím tắt nhanh *(nếu có)* | Công dụng |
| --- | --- | --- | --- |
| **`lazy.nvim`** *(Quản lý plugin)* | `:Lazy` · `:Lazy sync` · `:Lazy update` · `:Lazy restore` · `:Lazy profile` | — | Mở bảng quản lý plugin, cài/cập nhật/khôi phục theo `lazy-lock.json`, đo tốc độ khởi động |
| **`mason.nvim`** *(Kho LSP/Formatter/DAP)* | `:Mason` · `:MasonInstall <ten-goi>` · `:MasonUpdate` · `:MasonToolsInstall` | — | Mở giao diện kho công cụ (cài/xóa/cập nhật LSP, Formatter, Debugger bằng phím `i`/`u`/`X`) |
| **LSP tích hợp** *(`nvim-lspconfig`)* | `:LspInfo` · `:LspRestart` · `:LspStart` · `:LspStop` · `:LspLog` | `<Space>rr` · `<Space>ss` | Kiểm tra LSP nào đang gắn vào file hiện tại, khởi động lại LSP khi vừa cài thêm thư viện |
| **`conform.nvim`** *(Format code)* | `:ConformInfo` | `<Space>f` *(hoặc tự chạy khi `:w`)* | Xem formatter nào đang chạy cho file hiện tại và xem log nếu format gặp lỗi cú pháp |
| **`nvim-treesitter`** *(Highlight 35 ngôn ngữ)* | `:TSInstall <ngon-ngu>` · `:TSUpdate` · `:TSInstallInfo` | — | Cài thêm parser highlight cho ngôn ngữ mới hoặc cập nhật toàn bộ parser |
| **`nvim-treesitter-context`** *(Sticky Scroll)* | `:TSContextToggle` | — | Bật / tắt thanh dính tiêu đề hàm, class, Widget Flutter ở 3 dòng trên cùng |
| **`nvim-tree.lua`** *(Cây thư mục)* | `:NvimTreeToggle` · `:NvimTreeFocus` · `:NvimTreeFindFile` | `<C-n>` · `<Space>e` | Bật/tắt cây thư mục, nhảy con trỏ về cây thư mục hoặc định vị file đang mở trong cây |
| **`telescope.nvim`** *(Tìm kiếm)* | `:Telescope` · `:Telescope find_files` · `:Telescope live_grep` · `:Telescope keymaps` | `<Space>ff` · `<Space>fg` · `<Space>fb` | Mở danh sách toàn bộ bộ lọc Telescope, tìm file, tìm chữ, tra cứu mọi phím tắt đang có |
| **`grug-far.nvim`** *(Tìm & Thay thế)* | `:GrugFar` | `<Space>sr` · `<Space>sf` | Mở bảng tìm & thay thế hàng loạt trên toàn dự án hoặc file hiện tại |
| **`trouble.nvim`** *(Bảng Problems)* | `:Trouble diagnostics toggle` · `:Trouble qflist toggle` | `<Space>xx` · `<Space>xd` *(hoặc click góc phải dưới)* | Bật/tắt bảng tổng hợp toàn bộ lỗi & cảnh báo toàn dự án / file hiện tại / Quickfix |
| **`todo-comments.nvim`** | `:TodoTelescope` · `:TodoTrouble` | `<Space>ft` | Liệt kê tất cả `TODO`, `FIXME`, `NOTE`, `HACK` bằng Telescope hoặc Trouble |
| **`toggleterm.nvim`** *(Terminal nổi)* | `:ToggleTerm` | `<C-\>` · `<Space>tt` · `<Space>to` · `<Space>tk` | Mở/ẩn Terminal nổi giống Floaterm *(khuyến nghị dùng phím tắt để quản lý nhiều terminal)* |
| **`flutter-tools.nvim`** *(Flutter/Dart)* | `:FlutterRun` · `:FlutterDevices` · `:FlutterReload` · `:FlutterRestart` · `:FlutterOutlineToggle` · `:FlutterLogToggle` · `:FlutterQuit` | `<Space>fr` · `<Space>fd` · `<Space>fH` · `<Space>fR` · `<Space>fo` · `<Space>fl` · `<Space>fq` | Chạy app Flutter, chọn máy ảo/Chrome, Hot Reload/Restart, xem cây Widget & Dev Log |
| **`nvim-jdtls`** *(Java/Spring Boot)* | `:JdtCompile` · `:JdtUpdateConfig` · `:JdtRestart` | `<Space>jo` · `<Space>jv` · `<Space>jm` | Biên dịch lại project Java, nạp lại thay đổi `pom.xml`/`build.gradle`, khởi động lại JDTLS |
| **`gitsigns` + `fugitive` + `mergetool`** | `:Gitsigns preview_hunk` · `:Gitsigns blame_line` · `:Git` · `:Git status` · `:Git commit` · `:Gdiffsplit` · `:MergetoolToggle` | `<Space>gp` · `<Space>gr` · `<Space>gb` · `<Space>gl` · `<Space>mt` | Xem diff, blame, chạy lệnh Git trực tiếp và xử lý xung đột merge |
| **`noice.nvim`** *(Thông báo)* | `:Noice` · `:NoiceHistory` · `:NoiceDismiss` | `<Space>h` | Xem lại lịch sử thông báo hoặc tắt nhanh mọi popup thông báo đang hiện trên màn hình |
| **`nvim-dap`** *(Debug C/C++/Rust)* | `:DapContinue` · `:DapToggleBreakpoint` · `:DapTerminate` | `<Space>dc` · `<Space>db` · `<Space>dq` | Bắt đầu gỡ lỗi, đặt/gỡ breakpoint và kết thúc phiên debug |
| **`which-key.nvim`** *(Menu phím tắt)* | `:WhichKey` | `<Space>` · `<Space>?` | Mở bảng tra cứu toàn bộ phím tắt có icon màu |
| **`alpha-nvim`** *(Màn hình chào)* | `:Alpha` | — | Quay lại màn hình chào Dashboard bất cứ lúc nào |
| **`nvim-colorizer.lua`** *(Tô mã màu)* | `:ColorizerToggle` · `:ColorizerReloadAllBuffers` | — | Bật/tắt nhanh việc tô màu trực tiếp cho `#hex` / Tailwind / `0xFF...` trên file hiện tại |
| **Biên dịch & chạy nhanh** | `:CompileAndRunCodeOut` · `:CompileAndRunCodeIn` | `<A-1>` · `<A-2>` | Lưu, biên dịch & chạy file hiện tại ở console ngoài hoặc terminal split bên dưới |
| **Kiểm tra sức khỏe Neovim** | `:checkhealth` · `:checkhealth vim.lsp` · `:checkhealth conform` · `:checkhealth mason` | — | Tự chẩn đoán lỗi thiếu tool, kiểm tra LSP, formatter, Treesitter và provider |

---

## 5. LSP, Format 4 Spaces, Highlight & Debug

### A. Công cụ tự động cài qua Mason ([lua/plugins/mason.lua](lua/plugins/mason.lua))

| Nhóm | Công cụ tự cài | Ngôn ngữ / Mục đích |
| --- | --- | --- |
| **LSP lõi (luôn cài)** | `lua_ls`, `ts_ls`, `html`, `cssls`, `tailwindcss`, `pyright`, `clangd`, `yamlls`, `jsonls`, `dockerls`, `marksman`, `bashls` | Lua, JS/TS/React, HTML/CSS/Tailwind, Python, C/C++, YAML, JSON/JSONC, Docker, Markdown, Bash/Shell |
| **LSP tự cài khi máy có SDK** | `jdtls`, `rust-analyzer`, `gopls`, `intelephense`, `omnisharp`, `kotlin-language-server`, `ruby-lsp`, `zls` *(+ `dartls` từ Flutter SDK, `sourcekit` từ Swift/Xcode)* | **Java/Spring Boot, Rust, Go, PHP, C#/.NET, Kotlin, Ruby, Zig, Flutter/Dart, Swift** *(chỉ tải khi phát hiện SDK tương ứng — mở file ngôn ngữ chưa cài SDK sẽ không bao giờ báo crash)* |
| **LSP Frontend tùy chọn** | `vue-language-server`, `svelte-language-server`, `astro-language-server` *(cài 1 lệnh `:MasonInstall`, `lsp.lua` tự kích hoạt)* | **Vue, Svelte, Astro** |
| **Formatters** | `stylua`, `prettier`, `clang-format`, `ruff`, `shfmt`, `sql-formatter` *(+ tự cài `gofumpt`, `php-cs-fixer`, `csharpier`, `ktlint` khi có SDK; dùng sẵn `rustfmt`, `gofmt`, `zigfmt`, `dart_format`)* | Format bất đồng bộ qua **`conform.nvim`** |
| **Debugger (DAP)** | `codelldb` | Debug C / C++ / Rust qua `nvim-dap` + `nvim-dap-ui` |

- Cài/gỡ thủ công bất cứ lúc nào: `:Mason` hoặc `:MasonToolsInstall`.
- Thêm LSP mới: cài trong `:Mason` rồi thêm tên server vào bảng `enabled_servers` trong [lua/plugins/lsp.lua](lua/plugins/lsp.lua).

### B. Format bất đồng bộ chuẩn 4 Spaces ([lua/plugins/conform.lua](lua/plugins/conform.lua))
- Dùng **`conform.nvim`** với `format_after_save` bất đồng bộ (timeout 5 giây, fallback sang LSP) → bấm `:w` lưu ngay tức thì, **không bao giờ bị treo hay timeout**.
- **Thống nhất thụt lề 4 khoảng trắng (`Spaces = 4`)** cả khi gõ ([lua/config/options.lua](lua/config/options.lua)) lẫn khi format cho mọi ngôn ngữ: Lua, C/C++, Rust, JS/TS/React/Vue/Svelte/Astro, HTML, CSS/SCSS, JSON/JSONC, YAML, Markdown, Python, Java, PHP, C#, Kotlin, Zig, Bash, SQL *(ngoại lệ chuẩn ngôn ngữ: `dart format` bị Dart SDK khóa cứng 2 space; `Go` và `Makefile` dùng ký tự Tab thật hiển thị rộng 4 cột)*.
- Kiểm tra formatter đang chạy cho file hiện tại: `:ConformInfo`.
- 2 file quy tắc format dùng chung nằm trong `lua/config/format/` *(tự nhận trên mọi HĐH qua `stdpath("config")`)*:
  - [lua/config/format/.prettierrc](lua/config/format/.prettierrc) *(JS/TS/HTML/CSS/SCSS/JSON/JSONC/YAML/Markdown)*
  - [lua/config/format/.clang-format](lua/config/format/.clang-format) *(C/C++)*

<details>
<summary>Giải thích các tùy chọn trong file .clang-format (nếu bạn muốn tùy biến phong cách C/C++)</summary>

```yaml
BasedOnStyle: LLVM            # LLVM, Google, Chromium, Mozilla, WebKit, Microsoft
IndentWidth: 4                # Số khoảng trắng thụt lề
TabWidth: 4                   # Chiều rộng tab
UseTab: Never                 # Never, ForIndentation, Always
ColumnLimit: 0                # 0 = không tự ngắt dòng; hoặc đặt 100 / 120
BreakBeforeBraces: Attach     # Attach: { cùng dòng; Allman: { xuống dòng
AllowShortFunctionsOnASingleLine: None
PointerAlignment: Right       # Left: int* x; Right: int *x;
```
</details>

### C. Highlight cú pháp với `nvim-treesitter` ([lua/plugins/treesitter.lua](lua/plugins/treesitter.lua))
Cài sẵn **35 parser**: `lua`, `c`, `cpp`, `rust`, `go`, `gomod`, `gosum`, `html`, `css`, `javascript`, `typescript`, `tsx`, `vue`, `svelte`, `astro`, `dart`, `java`, `kotlin`, `c_sharp`, `php`, `ruby`, `zig`, `python`, `json`, `yaml`, `markdown`, `markdown_inline`, `sql`, `dockerfile`, `xml`, `bash`, `regex`, `gitignore`, `vim`, `vimdoc`.
```vim
:TSInstall <ten-ngon-ngu>   " Cài thêm ngôn ngữ khác nếu cần (VD: :TSInstall swift elixir)
:TSUpdate                   " Cập nhật toàn bộ parser
```

### D. Debug với `nvim-dap` ([lua/plugins/dap.lua](lua/plugins/dap.lua))
- Cấu hình sẵn `codelldb` đa nền tảng cho C / C++ / Rust và tự động bật/tắt cửa sổ biến & stack `dap-ui`.
- Muốn thêm adapter cho ngôn ngữ khác (Python, Java, JS...), xem: [nvim-dap Debug Adapter installation](https://codeberg.org/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation).

---

## 6. Hướng dẫn sử dụng nhanh & Bảng phím tắt đầy đủ (`<leader>` = `Space`)

### Quy ước ký hiệu phím & Làm quen nhanh 30 giây
- **Quy ước ký hiệu:** `<Space>` = phím cách (`<leader>`) · `<C-x>` = `Ctrl + x` · `<M-x>` / `<A-x>` = `Alt + x` · `<S-x>` = `Shift + x` · `<CR>` = `Enter` · `<Esc>` = `Esc` · `<BS>` = `Backspace`.
- **3 chế độ chính:** **`Normal`** *(di chuyển & bấm phím tắt — bấm `Esc` bất kỳ lúc nào để về chế độ này)* · **`Insert`** *(gõ chữ — bấm `i` để vào)* · **`Visual`** *(bôi đen văn bản — bấm `v` để vào)*.
- **Quên phím tắt?** Ở chế độ `Normal`, bấm phím **`Space`** → menu **`which-key`** *(đủ icon màu)* hiện ra ngay lập tức *(trong menu dùng `<C-d>`/`<C-u>` để cuộn, `<BS>` quay lại nhóm trước, `<Esc>` để đóng)*. Bấm **`<Space>?`** để xem riêng phím tắt cục bộ của ngôn ngữ đang mở.
- **Lệnh cơ bản:** `:w` *(lưu file)* · `:q` *(thoát)* · `:wq` *(lưu & thoát)* · `:q!` *(thoát không lưu)* · `:qa` *(thoát tất cả cửa sổ)*.

### A. Điều hướng, Cửa sổ, Buffer & Soạn thảo chung
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>` | Normal / Visual | Mở ngay menu gợi ý phím tắt **`which-key`** theo từng nhóm |
| `<Space>?` | Normal | Xem riêng phím tắt cục bộ của file/ngôn ngữ đang mở |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Chuyển con trỏ sang cửa sổ **Trái / Dưới / Trên / Phải** *(NvimTree ↔ Code ↔ Terminal)* |
| `<M-Left>` / `<M-Right>` | Normal | Thu hẹp / mở rộng chiều ngang cửa sổ split (`Alt + ← / →`) |
| `<M-Up>` / `<M-Down>` | Normal | Thu gọn / tăng chiều cao cửa sổ split (`Alt + ↑ / ↓`) |
| `<M-j>` / `<M-k>` | Normal / Visual | Đẩy dòng hiện tại hoặc cả đoạn code đang bôi đen xuống / lên (`Alt + j / k`) |
| `<Space>1` .. `<Space>9` | Normal | Nhảy thẳng tới tab buffer số 1..9 hiển thị trên thanh Tabline phía trên |
| `<S-Tab>` / `<Space>bn` | Normal | Chuyển sang tab buffer tiếp theo |
| `<Space>bp` | Normal | Quay lại tab buffer trước đó |
| `<S-w>` / `<Space>bd` | Normal | Đóng tab buffer hiện tại |
| `<Space>bo` | Normal | Đóng **tất cả** buffer khác, chỉ giữ lại file đang mở |
| `u` / `<S-u>` | Normal | Undo *(hoàn tác — hỗ trợ **xuyên phiên** `undofile`, đóng mở lại file vẫn Undo được)* / Redo (`:redo`) |
| `s` / `S` | Normal / Visual / Operator | **Flash Jump**: bấm `s` + 2 ký tự để nhảy thẳng tới bất kỳ từ nào trên màn hình (`S` chọn theo khối Treesitter ở Normal/Operator) |
| `r` / `R` | Operator *(sau `d`/`y`/`c`)* | **Remote Flash**: xóa/copy/sửa nhanh ở vị trí xa trên màn hình rồi tự quay về chỗ cũ (`R` tìm chọn theo khối Treesitter) |
| `af` / `if` · `ac` / `ic` · `aa` / `ia` | Visual / Operator *(sau `v`/`d`/`y`/`c`)* | Chọn / xóa / copy trọn **hàm** (`af`/`if`), **class** (`ac`/`ic`) hoặc **tham số** (`aa`/`ia`) — VD: `yaf` copy cả hàm, `daf` xóa cả hàm |
| `]f` / `[f` · `]c` / `[c` | Normal | Nhảy nhanh tới **hàm** (`]f`/`[f`) hoặc **class** (`]c`/`[c`) tiếp theo / trước đó |
| `gcc` / `gc` | Normal / Visual | Comment / bỏ comment nhanh dòng hiện tại (`gcc`) hoặc khối bôi đen (`gc`) |
| `ys` / `cs` / `ds` / `S` | Normal / Visual | Bọc / đổi / xóa cặp ngoặc & nháy *(`nvim-surround`: VD `ysiw"` bọc từ bằng `""`, `cs"'` đổi `""`→`''`, `ds(` xóa `()`, Visual `S"` bọc đoạn chọn)* |
| `za` / `zR` / `zM` | Normal | Gập/mở khối code tại con trỏ (`za`) · mở hết fold (`zR`) · gập hết fold (`zM`) |
| `//` | Visual | Tìm kiếm nhanh đúng đoạn chữ đang bôi đen trong file |
| `<Esc>` | Normal | Tắt màu tô sáng của kết quả tìm kiếm (`:noh`) |
| `<Space>h` | Normal | Mở lịch sử toàn bộ thông báo (`:NoiceHistory`) |
| `<A-1>` | Normal | Lưu, biên dịch & chạy nhanh file ở console ngoài *(C, C++, Rust, Go, Python, JS, Java, PHP, Ruby, Dart, Zig, Bash, HTML)* |
| `<A-2>` | Normal | Lưu, biên dịch & chạy nhanh file trong cửa sổ terminal split bên dưới |

### B. Cây thư mục (`NvimTree`)
| Phím tắt | Ngữ cảnh | Chức năng |
| --- | --- | --- |
| `<C-n>` / `<Space>e` | Normal (bất kỳ đâu) | Bật / tắt thanh cây thư mục **NvimTree** bên trái |
| `<CR>` / `o` | Trong NvimTree | Mở file hoặc đóng/mở thư mục |
| `v` / `s` | Trong NvimTree | Mở file ở cửa sổ chia đôi **dọc** (`v`) / **ngang** (`s`) |
| `a` | Trong NvimTree | Tạo **file mới** *(gõ tên có dấu `/` ở cuối như `utils/` để tạo thư mục)* |
| `r` | Trong NvimTree | Đổi tên file / thư mục đang chọn |
| `d` | Trong NvimTree | Xóa file / thư mục đang chọn |
| `x` / `c` / `p` | Trong NvimTree | Cắt (`x`) / Sao chép (`c`) / Dán (`p`) file hoặc thư mục |
| `H` / `I` | Trong NvimTree | Ẩn/hiện file ẩn bắt đầu bằng `.` (`H`) · ẩn/hiện file nằm trong `.gitignore` (`I`) |
| `R` / `g?` | Trong NvimTree | Làm mới lại cây thư mục (`R`) · xem bảng trợ giúp đầy đủ phím NvimTree (`g?`) |

### C. Tìm kiếm & Thay thế nhanh (`Telescope` + `grug-far` + `todo-comments`)
| Phím tắt | Chế độ / Ngữ cảnh | Chức năng |
| --- | --- | --- |
| `<Space>ff` | Normal | Tìm file trong toàn dự án siêu tốc bằng `fd` (`find_files`) |
| `<Space>fg` | Normal | Tìm chuỗi chữ / nội dung trong toàn dự án bằng `ripgrep` (`live_grep`) |
| `<Space>fb` | Normal | Tìm và nhảy nhanh trong các file (buffer) đang mở |
| `<Space>f.` | Normal | Mở danh sách các file vừa chỉnh sửa gần đây (`oldfiles`) |
| `<Space>fs` | Normal | Tìm nhanh hàm / class / biến trong **file hiện tại** |
| `<Space>fS` | Normal | Tìm nhanh hàm / class / controller trên **toàn dự án** |
| `<Space>ft` | Normal | Liệt kê & tìm tất cả ghi chú `TODO` / `FIXME` / `NOTE` toàn dự án |
| `<Space>sr` | Normal / Visual | Mở bảng **Tìm & Thay thế hàng loạt toàn dự án** (`grug-far`, giống `Ctrl+Shift+H`) |
| `<Space>sf` | Normal | Mở bảng **Tìm & Thay thế nhanh trong file hiện tại** (`grug-far`) |
| `<Space>fh` | Normal | Tìm tài liệu hướng dẫn tích hợp của Neovim (`help_tags`) |
| `<C-n>` / `<C-p>` *(hoặc `↑`/`↓`)* | Trong Telescope | Di chuyển chọn kết quả dưới / trên |
| `<CR>` / `<C-v>` / `<C-x>` / `<C-t>` | Trong Telescope | Mở kết quả ở cửa sổ hiện tại / split dọc / split ngang / tab mới |
| `<C-u>` / `<C-d>` | Trong Telescope | Cuộn khung xem trước (Preview) lên / xuống |
| `<C-q>` / `<Esc>` | Trong Telescope | Đưa toàn bộ kết quả tìm được vào Quickfix List (`<C-q>`) · đóng cửa sổ (`<Esc>`) |

### D. LSP, Format & Bảng lỗi (`Trouble`)
| Phím tắt | Chế độ / Ngữ cảnh | Chức năng |
| --- | --- | --- |
| `gd` | Normal | Nhảy tới nơi định nghĩa hàm / biến / class (`Go to Definition`) |
| `gi` | Normal | Nhảy tới phần triển khai (`Go to Implementation`) |
| `gr` | Normal | Xem danh sách tất cả nơi đang tham chiếu (`References`) |
| `H` | Normal | Hiện popup tài liệu mô tả hàm / kiểu dữ liệu (`Hover Docs`) |
| `<Space>rn` | Normal | Đổi tên biến / hàm / class đồng bộ trên toàn dự án (`Rename Symbol`) |
| `<Space>ca` | Normal | Mở danh sách gợi ý sửa lỗi nhanh, tự thêm import (`Code Action`) |
| `<Space>f` | Normal / Visual | Format code thủ công bất đồng bộ chuẩn 4 spaces *(tự chạy sẵn khi `:w`)* |
| `<Space>ld` | Normal | Mở popup xem chi tiết toàn bộ thông báo lỗi trên dòng đang đứng |
| `]d` / `[d` | Normal | Nhảy tới lỗi / cảnh báo tiếp theo (`]d`) hoặc trước đó (`[d`) |
| `<Space>lq` | Normal | Đưa toàn bộ lỗi của file hiện tại vào danh sách Loclist |
| `<Space>xx` *(hoặc click trái ` Problems` ở góc phải dưới)* | Normal | Bật / tắt bảng **Problems toàn dự án** (`Trouble`) |
| `<Space>xd` *(hoặc click trái ` 0  0` ở góc phải dưới)* | Normal | Bật / tắt bảng **Problems của file hiện tại** (`Trouble`) |
| `<Space>xq` | Normal | Bật / tắt danh sách Quickfix (`Trouble`) |
| `<Space>rr` / `<Space>ss` | Normal | Khởi động lại LSP (`:LspRestart`) / Khởi chạy LSP (`:LspStart`) |
| `<CR>` / `o` / `q` / `?` | Trong bảng Trouble | Nhảy tới dòng lỗi (`<CR>`) · nhảy tới lỗi & đóng bảng (`o`) · đóng bảng (`q`) · xem trợ giúp (`?`) |

### E. Gợi ý code & Snippet (`nvim-cmp` + `friendly-snippets`)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<C-n>` | Insert / Select | Chọn mục gợi ý tiếp theo *(nếu popup chưa mở thì tự mở popup gợi ý)* |
| `<S-n>` | Insert | Chọn mục gợi ý phía trên |
| `<Tab>` | Insert | Xác nhận chèn mục đang chọn / bung snippet *(VD: gõ `stless` hoặc `stful` trong Flutter rồi bấm `Tab`)* |
| `<C-j>` | Insert | Chủ động bật popup gợi ý tại vị trí con trỏ |
| `<C-e>` | Insert | Hủy và đóng popup gợi ý |
| `<C-d>` / `<C-f>` | Insert | Cuộn khung tài liệu mô tả bên cạnh popup gợi ý lên (`<C-d>`) / xuống (`<C-f>`) |

### F. Flutter / Dart *(tự kích hoạt khi mở file `.dart`)*
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>fr` | Normal | Chạy ứng dụng Flutter (`FlutterRun`) |
| `<Space>fH` | Normal | Hot Reload nhanh giữ nguyên state (`FlutterHotReload`) |
| `<Space>fR` | Normal | Hot Restart khởi động lại app (`FlutterHotRestart`) |
| `<Space>fd` | Normal | Chọn thiết bị / máy ảo chạy app (`FlutterDevices`) |
| `<Space>fo` | Normal | Bật / tắt cây cấu trúc Widget (`FlutterOutlineToggle`) |
| `<Space>fl` | Normal | Bật / tắt cửa sổ log chạy app (`FlutterLogToggle`) |
| `<Space>fq` | Normal | Dừng phiên chạy Flutter hiện tại (`FlutterQuit`) |

### G. Java / Spring Boot *(tự kích hoạt khi mở file `.java`)*
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>jo` | Normal | Sắp xếp và xóa các import thừa (`Organize Imports`) |
| `<Space>jv` | Normal | Tách biểu thức đang chọn thành biến cục bộ (`Extract Variable`) |
| `<Space>jm` | Visual | Tách đoạn code bôi đen thành một hàm/method mới (`Extract Method`) |

### H. Git (`gitsigns` + `fugitive` + `mergetool`)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `]h` / `[h` | Normal | Nhảy tới đoạn thay đổi Git (hunk) tiếp theo (`]h`) / trước đó (`[h`) |
| `<Space>gp` | Normal | Mở popup xem nhanh diff của đoạn code vừa sửa (`Preview Hunk`) |
| `<Space>gr` | Normal | Hoàn tác đoạn code vừa sửa về bản commit gần nhất (`Reset Hunk`) |
| `<Space>gb` | Normal | Bật / tắt dòng thông tin người & thời điểm commit cuối dòng (`Git Blame Line`) |
| `<Space>gl` | Normal | Mở đồ thị lịch sử commit Git (`git log --graph`) trong Terminal nổi |
| `<Space>mt` | Normal | Bật / tắt giao diện xử lý xung đột Merge (`MergetoolToggle`) |

### I. Terminal nổi (`toggleterm.nvim` — giao diện kiểu Floaterm)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<C-\>` | Normal & Terminal | Bật / tắt nhanh cửa sổ Terminal nổi *(đang gõ lệnh trong terminal bấm là ẩn ngay, không cần bấm `<Esc>` trước)* |
| `<Space>tt` | Normal | Bật / tắt Terminal nổi hiện tại |
| `<Space>to` | Normal | Mở thêm 1 cửa sổ Terminal mới *(chạy song song nhiều tiến trình như backend + frontend)* |
| `<Space>tk` | Normal | Tắt hẳn Terminal hiện tại và tự chuyển sang Terminal còn mở |
| `<Space>tn` / `<Space>tp` | Normal | Chuyển qua lại giữa các Terminal đang mở *(tiếp theo / trước đó)* |
| `<Space>tf` | Normal | Đưa con trỏ quay về cửa sổ code bên trái |
| `<Esc>` | Terminal | Thoát khỏi chế độ gõ lệnh Terminal về chế độ `Normal` *(để cuộn xem log, copy kết quả)* |

### J. Lưu & Khôi phục phiên làm việc (`persistence.nvim`)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>qs` | Normal | Khôi phục toàn bộ các file/tab đang code dở của thư mục dự án hiện tại |
| `<Space>ql` | Normal | Khôi phục phiên làm việc gần nhất *(dù mở Neovim ở thư mục khác)* |
| `<Space>qd` | Normal | Tạm tắt tự động lưu phiên cho lần thoát Neovim này |

### K. Debug (`nvim-dap` + `dap-ui`)
| Phím tắt | Chế độ | Chức năng |
| --- | --- | --- |
| `<Space>db` | Normal | Đặt hoặc gỡ điểm dừng Breakpoint tại dòng hiện tại |
| `<Space>dc` | Normal | Bắt đầu phiên Debug hoặc chạy tiếp tới Breakpoint kế tiếp (`Continue`) |
| `<Space>dn` | Normal | Chạy từng dòng, đi qua hàm (`Step Over`) |
| `<Space>di` | Normal | Đi sâu vào bên trong hàm đang gọi (`Step Into`) |
| `<Space>do` | Normal | Thoát ra khỏi hàm hiện tại (`Step Out`) |
| `<Space>dp` | Normal | Tạm dừng chương trình đang chạy (`Pause`) |
| `<Space>dl` | Normal | Xóa toàn bộ các Breakpoint đã đặt |
| `<Space>dq` | Normal | Kết thúc phiên Debug và tự đóng giao diện `dap-ui` (`Terminate`) |

### L. Màn hình chào (`alpha-nvim`) & Quản lý gói (`:Mason` / `:Lazy`)
| Phím tắt | Ngữ cảnh | Chức năng |
| --- | --- | --- |
| `f` / `e` / `p` | Màn hình chào Alpha | Tìm file (`f`) · Tạo file mới (`e`) · Mở nhanh thư mục dự án mặc định (`p`) |
| `s` / `r` / `t` / `c` / `q` | Màn hình chào Alpha | Khôi phục phiên (`s`) · File gần đây (`r`) · Tìm chữ toàn dự án (`t`) · Mở `init.lua` (`c`) · Thoát (`q`) |
| `<CR>` / `i` / `u` / `U` / `X` | Trong cửa sổ `:Mason` | Xem chi tiết (`<CR>`) · Cài gói (`i`) · Cập nhật gói (`u`) · Cập nhật tất cả (`U`) · Gỡ gói (`X`) |
| `c` / `C` / `<C-f>` / `<C-c>` / `q` | Trong cửa sổ `:Mason` | Kiểm tra bản mới 1 gói (`c`) / tất cả (`C`) · Lọc theo ngôn ngữ (`<C-f>`) · Hủy cài (`<C-c>`) · Đóng (`q`) |

- **Tùy chỉnh nút `p` trên màn hình chào theo máy bạn:** đặt biến môi trường `NVIM_PROJECT_DIR` trỏ tới thư mục dự án hay làm nhất *(hoặc sửa trực tiếp trong [lua/plugins/alpha-nvim.lua](lua/plugins/alpha-nvim.lua))*. Nếu chưa đặt, nút `p` sẽ mở Telescope ngay trong thư mục hiện tại.

---

## 7. Lưu ý nâng cao (C++, Java, Flutter, Neovide, Hiệu ứng & `:checkhealth`)

- **C / C++:**
  - [lua/plugins/lsp.lua](lua/plugins/lsp.lua) tự ưu tiên chạy `clangd` đi cùng `g++` (MinGW, target `x86_64-w64-mingw32`) để nhận chuẩn `<bits/stdc++.h>`; nếu máy chỉ có `clangd` từ Mason đi kèm `scoop install gcc`, cấu hình tự thêm `fallbackFlags` trỏ đúng về MinGW `--sysroot`.
  - Muốn dùng hàm đo thời gian bài tập C++, bạn có thể chép file [devcpp_timer.h](https://github.com/mihkhoi/dotfiles/blob/master/neovim/devcpp_timer.h) vào thư mục `include` của MinGW *(VD: `C:\mingw64\include`)*.
- **Java / Spring Boot:**
  - `nvim-jdtls` tự quét JDK, tự nạp `lombok.jar` từ Mason và tách thư mục workspace theo hash đường dẫn dự án (chạy nhiều backend cùng lúc không xung đột). Lần đầu mở project Maven/Gradle mới cần ~10–20 giây để lập chỉ mục.
- **Flutter / Dart:**
  - `flutter-tools.nvim` tự bật `widget_guides`, nhãn đóng widget (`// Column`, `// Container`) và tự loại trừ SDK/Pub Cache khỏi phân tích để giảm RAM.
- **Chạy trên GUI [Neovide](https://neovide.dev/):**
  - Tạo thư mục `neovide` (Windows: `%APPDATA%\neovide\config.toml`, macOS/Linux: `~/.config/neovide/config.toml`) và chép [config.toml](https://github.com/mihkhoi/dotfiles/blob/master/neovim/config.toml) vào. Tham khảo [Neovide Config Docs](https://neovide.dev/config-file.html).
- **Bật lại hiệu ứng con trỏ & cuộn mượt giống Neovide trên Terminal:**
  - Hiện `smear-cursor.nvim` và `neoscroll.nvim` đang đặt `enabled = false` trong [lua/plugins/init.lua](lua/plugins/init.lua) để tối ưu độ mượt khi làm đồ án. Đổi `enabled = true` ở 2 plugin đó rồi mở lại Neovim nếu muốn bật hiệu ứng.
- **Thanh trạng thái & giao diện NvChad:**
  - Góc phải thanh trạng thái [lua/plugins/lualine.lua](lua/plugins/lualine.lua) hiển thị gọn 3 nhóm: `utf-8 ` · `filetype` · bộ đếm lỗi ` 0  0` & nút **` Problems (N)`** *(tự đổi màu xanh lá / xanh dương / vàng đậm / đỏ đậm theo mức độ lỗi; click chuột trái để bật/tắt bảng `Trouble`)*.
  - Đổi tông màu popup/Telescope/WhichKey/Indent: chỉnh các nhóm `Cmp*`, `Telescope*`, `WhichKey*`, `Ibl*` trong [lua/plugins/init.lua](lua/plugins/init.lua); đổi icon/độ trễ menu `Space` trong [lua/plugins/which-key.lua](lua/plugins/which-key.lua).
- **Chống crash đa ngôn ngữ ([lua/plugins/lsp.lua](lua/plugins/lsp.lua), [lua/plugins/conform.lua](lua/plugins/conform.lua), [lua/config/command.lua](lua/config/command.lua)):**
  - Mọi LSP server, `jdtls` (Java), `flutter-tools` (Dart), `codelldb` (DAP) và lệnh chạy nhanh `<A-1>`/`<A-2>` đều tự kiểm tra sự tồn tại của binary/SDK trước khi chạy — mở nhầm file của ngôn ngữ máy chưa cài SDK hoặc lưu file nặng `BigFileGuard` (>1,5 MB) sẽ **không bao giờ gây crash hay treo Neovim**; `rust_analyzer` tự dùng `clippy` nếu đã cài hoặc tự lùi về `check`.
- **Tối ưu chống giật khi gõ & khi lưu song song chạy dự án (`BigFileGuard`) ([lua/config/options.lua](lua/config/options.lua)):**
  - Tắt `treesitter indent` *(hay gây khựng 10–16ms mỗi lần Enter trên file Dart/Java dài)* để dùng `smartindent` + `conform.nvim`, giới hạn `nvim-colorizer` chỉ chạy trên file UI *(tắt `tailwind` trên `.dart`)*, và bật debounce/throttle cho `nvim-cmp` (`60ms`), `lualine` (`150ms`, đọc Git trực tiếp từ `gitsigns` không gọi thêm `git.exe`), `noice` (`throttle = 250ms` + `notify` tĩnh không animation).
  - Khi lưu file Flutter `.dart`, `conform.nvim` ưu tiên format qua **`dartls` LSP trong RAM (~60 ms)** thay vì khởi chạy lại CLI `dart format` (~1 giây); `nvim-tree` chặn theo dõi thư mục `build/`, `.dart_tool/`, `target/`, `node_modules/` (`max_events = 100`, `debounce = 250ms`); `jdtls` tối ưu RAM (`-Xmx1G` + G1GC) để chạy song song Spring Boot + Flutter mượt mà.
  - Bật **`undofile = true`** (lưu lịch sử Undo xuyên phiên), tự nhớ vị trí con trỏ (`BufReadPost`), nháy sáng 150ms vùng vừa copy (`TextYankPost`), và tự tắt Treesitter/syntax/undofile cho file nặng > **1,5 MB** (`BigFileGuard`).
- **Trạng thái `:checkhealth`:**
  - Đã chuyển sang `toggleterm.nvim` (100% Lua), tắt `luarocks` + provider Perl/Ruby không dùng và cài sẵn parser `regex`, nên `:checkhealth` của `lazy`, `vim.lsp`, `vim.provider`, `conform`, `dap`, `noice`, `telescope`, `vim.treesitter` đều xanh ✅ *(các cảnh báo tùy chọn như `Go/PHP/Ruby` trong Mason, `ast-grep`, `mini.icons`, `jsregexp`, `tree-sitter` CLI có thể bỏ qua an toàn)*.

---

## 8. Khắc phục lỗi thường gặp (Troubleshooting)

| Vấn đề gặp phải | Nguyên nhân & Cách xử lý nhanh |
| --- | --- |
| **Icon hiện ô vuông `□` hoặc dấu `?`** | Terminal chưa dùng Nerd Font. Cài **[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)** → chọn trong cài đặt của Terminal → mở lại Terminal. |
| **Windows báo lỗi `ExecutionPolicy` khi cài Scoop** | Chạy `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` trong PowerShell thường rồi chạy lại lệnh cài Scoop. |
| **Đã cài `rg`, `fd`, `gcc`, `java`, `flutter` nhưng Neovim báo không thấy** | Terminal cũ chưa nạp `PATH` mới. Đóng hẳn cửa sổ Terminal rồi mở lại, kiểm tra bằng `rg --version`, `gcc --version`. |
| **C++ báo đỏ `#include <bits/stdc++.h> not found`** | Chưa có MinGW GCC trong `PATH` (hoặc cài nhầm bản thiếu header). Cài bằng `scoop install gcc` hoặc WinLibs bản đầy đủ, mở lại Terminal rồi vào Neovim chạy `:LspRestart`. |
| **Lần đầu mở dự án Java / Flutter chưa thấy gợi ý code ngay** | `jdtls` và `dartls` cần khoảng **10–20 giây** ở lần mở đầu tiên để lập chỉ mục thư viện. Chờ xong các lần sau sẽ phản hồi tức thì. |
| **Lưu file `.dart` vẫn bị format về 2 khoảng trắng thay vì 4** | Do chuẩn `dart_style` của Dart SDK (`dartls` & `dart format`) khóa cứng 2 space. Nếu muốn tự thụt 4 space thủ công, tắt format riêng cho `dart` trong `format_after_save` của [lua/plugins/conform.lua](lua/plugins/conform.lua). |
| **Bấm vào ` Problems (0)` hiện `No results for diagnostics`** | Hoàn toàn bình thường vì đang 0 lỗi. Khi code có lỗi/cảnh báo, click chuột trái vào ``/` Problems (N)` (hoặc `<Space>xx` / `<Space>xd`) sẽ mở/đóng bảng `Trouble` ngay. |
| **Quên phím tắt khi mới dùng** | Bấm phím **`Space`** ở Normal mode để hiện menu **`which-key`** đủ icon; bấm **`<Space>?`** xem phím riêng của ngôn ngữ đang mở. |
| **Cài lần đầu bị đứt mạng nên thiếu plugin / LSP / parser** | Mở lại Neovim rồi chạy lần lượt `:Lazy sync`, `:MasonToolsInstall`, `:TSUpdate`. |
