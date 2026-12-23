# 03 — Project Setup & Git Workflow

Thiết lập đúng ngay từ phút đầu tiên giúp bạn tránh 90% lỗi khó chịu về độ phân giải màn hình, bug kiểu dữ liệu ngầm và xung đột Git.

---

## 1. Cấu hình Project Settings Chuẩn cho Game 2D

Mỗi khi tạo một project Godot 4 mới, hãy kiểm tra 4 nhóm cấu hình sau trong **Project → Project Settings** (bật nút **Advanced Settings** ở góc trên phải):

### A. Display / Window (Scale màn hình sắc nét)
- `display/window/size/viewport_width`: `1280` (hoặc `640` / `320` nếu làm Pixel Art)
- `display/window/size/viewport_height`: `720` (hoặc `360` / `180` cho Pixel Art)
- `display/window/stretch/mode`: `canvas_items` (cho vector/HD 2D) hoặc `viewport` (cho Pixel Art)
- `display/window/stretch/aspect`: `keep` (giữ nguyên tỉ lệ 16:9, không bị méo hình)

### B. Debug / GDScript (Strict Typing)
- `debug/gdscript/warnings/untyped_declaration`: `1` (Warn) hoặc `2` (Error)
- `debug/gdscript/warnings/unsafe_property_access`: `1` (Warn)
- `debug/gdscript/warnings/unsafe_method_access`: `1` (Warn)
- `debug/gdscript/warnings/unused_variable`: `1` (Warn)

### C. Layer Names (Đặt tên cho Collision Layers)
Đừng bao giờ để Layer 1, Layer 2, Layer 3 không có tên! Vào `Layer Names → 2D Physics` và đặt tên rõ ràng:
- Layer 1: `player`
- Layer 2: `hazard` (hoặc `enemy`)
- Layer 3: `world`
- Layer 4: `collectible`

### D. Input Map (Không hardcode phím bấm trong code)
Đừng viết `Input.is_key_pressed(KEY_W)` trong script! Hãy định nghĩa các **Action** trong **Project → Project Settings → Input Map**:
- `move_left` (`A`, `Left Arrow`)
- `move_right` (`D`, `Right Arrow`)
- `move_up` (`W`, `Up Arrow`)
- `move_down` (`S`, `Down Arrow`)
- `dash` (`Space`, `Shift`)

Khi làm vậy, sau này thêm hỗ trợ tay cầm (Gamepad) hoặc màn hình Keybind Remapping sẽ cực kỳ dễ dàng.

---

## 2. Cấu trúc Thư mục Chuẩn trong một Godot Project

Có 2 cách tổ chức phổ biến: theo **Loại file** (`scripts/`, `scenes/`, `assets/`) hoặc theo **Tính năng (Feature-based)** — cách Feature-based vượt trội hơn hẳn khi project lớn lên:

```text
project/
├── project.godot
├── scenes/
│   ├── main/
│   │   ├── main.tscn
│   │   └── main.gd
│   ├── player/
│   │   ├── player.tscn
│   │   └── player.gd
│   ├── hazard/
│   │   ├── hazard.tscn
│   │   └── hazard.gd
│   └── ui/
│       ├── hud.tscn
│       └── hud.gd
├── resources/          # Custom .tres data files
├── assets/             # Sprites, audio, fonts (nếu có)
└── autoloads/          # Global singletons (chỉ tạo khi thực sự cần)
```

---

## 3. Git Workflow An toàn cho Godot 4

Tin vui: **Godot cực kỳ thân thiện với Git** vì gần như mọi file cấu hình (`.godot`, `.tscn`, `.tres`, `.gd`) đều là **plain text** dễ đọc diff!

### Những quy tắc vàng:
1. **Luôn ignore `.godot/`**: Thư mục `.godot/` chỉ chứa cache import và shader cache — Godot tự tái tạo 100% khi bạn mở project. Đã được cấu hình sẵn trong `.gitignore` gốc của repo.
2. **Luôn commit các file `.uid` (Godot 4.4+)**: Godot 4.4–4.8 tự tạo file `.gd.uid` (và `.uid` cho tài nguyên) để giữ ID định danh cố định. Hãy **commit các file `.uid` này lên Git** — nhờ chúng bạn có thể di chuyển hoặc đổi tên file mà không làm hỏng tham chiếu trong Scene.
3. **Đóng hoặc lưu Scene trước khi `git checkout` / `git pull`**: Tránh việc Godot Editor ghi đè lại file cũ đang mở trong RAM lên bản mới vừa pull về.
4. **Commit theo từng tính năng nhỏ (Atomic Commits)**: Ví dụ:
   - `feat(stage-01): add player 8-way movement`
   - `feat(stage-01): add hazard spawner and collision`
   - `feat(stage-01): add dash mechanic with cooldown`
5. **Không đổi tên / di chuyển file ngoài Godot Editor** nếu đã có `.tscn` tham chiếu tới nó: hãy di chuyển trực tiếp trong **FileSystem Dock** của Godot để engine tự cập nhật `res://` và `uid://` references.
