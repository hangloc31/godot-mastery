# Progress Tracker — Godot Mastery

Đánh dấu `[x]` sau khi bạn đã **thực sự hiểu và tự tay code xong** từng mục. Đừng vội chuyển giai đoạn nếu chưa vượt qua các mục **Mastery Check**.

---

## Stage 00 — Setup & Godot Mental Model
- [ ] Cài đặt Godot 4.3+ Standard và làm quen giao diện Editor
- [ ] Đọc `01-godot-mental-model.md` (Scene Tree, Composition, Hệ tọa độ 2D)
- [ ] Đọc `02-typed-gdscript-for-devs.md` (Static typing, `@export`, `@onready`, Signals)
- [ ] Đọc `03-project-setup-and-git.md` (Project Settings chuẩn & Git workflow)
- [ ] **Mastery Check**: Tự tạo thử 1 project trống bật Strict Typing Warnings và tạo 1 Scene nhỏ có script gắn kèm không lỗi warning.

## Stage 01 — 2D Foundations & Core Game Loop
- [ ] Đọc `01-game-loop-and-movement.md`
- [ ] Đọc `02-physics-collisions-and-signals.md`
- [ ] Đọc `03-spawning-timers-and-ui.md`
- [ ] Mở & chạy thành công Mini-Project **Neon Dodge** (`stages/01-2d-foundations/project/project.godot`)
- [ ] Bài tập 1: Thêm cơ chế **Dash** (cooldown + tốc độ đột biến + đổi màu)
- [ ] Bài tập 2: Thêm **Difficulty Scaling** theo thời gian sống sót
- [ ] Bài tập 3: Thêm **Collectible Orbs** & điểm thưởng bằng `Area2D` + Signal
- [ ] Bài tập 4: Thêm **Screen Shake** & **Hit Flash** bằng `Tween`
- [ ] Bài tập 5: Lưu **High Score** bền vững bằng `ConfigFile` (`user://`)
- [ ] **Mastery Check**: Có thể giải thích rõ sự khác biệt giữa Collision Layer & Mask và nguyên tắc *Call Down, Signal Up*.

## Stage 02 — 2D Action Platformer & Game Feel
- [ ] Thiết kế level với `TileMapLayer`
- [ ] Cài đặt Coyote Time, Jump Buffering & Variable Jump Height
- [ ] Xây dựng Node-based Finite State Machine (FSM) cho Player
- [ ] Thêm `Camera2D` smoothing, `GPUParticles2D` & `AudioStreamPlayer2D`
- [ ] Hoàn thành Mini-Project **Precision 2D Platformer**

## Stage 03 — Systems, Data & Architecture
- [ ] Thiết kế dữ liệu bằng Custom `Resource` (`.tres`)
- [ ] Xây dựng Component Pattern (`HealthComponent`, `Hitbox`, `Hurtbox`)
- [ ] Xây dựng Scene Manager & hệ thống Save/Load
- [ ] Hoàn thành Mini-Project **Top-Down Action RPG Slice**

## Stage 04 — Transition to 3D
- [ ] Làm chủ `Transform3D`, `Basis`, `CharacterBody3D`
- [ ] Dựng Third-Person Camera Rig với `SpringArm3D`
- [ ] Thiết lập Lighting, `GridMap`/CSG và `NavigationRegion3D`
- [ ] Hoàn thành Mini-Project **3D Exploration / Action Prototype**

## Stage 05 — Visual Polish, Shaders & Performance
- [ ] Viết ít nhất 3 shader 2D/3D (Hit Flash, Outline, Dissolve/Water)
- [ ] Dùng Profiler tìm và tối ưu bottleneck trên bài test tải cao
- [ ] Viết Automated Tests (GUT / GdUnit4) cho logic game cốt lõi

## Stage 06 — Production, Export & Shipping
- [ ] Xây dựng Settings Menu (Display, Audio, Keybind Remapping)
- [ ] Thiết lập Localization cơ bản
- [ ] Xuất bản build Windows & Web/HTML5 chạy ổn định trên máy ngoài

## Capstone — Your Original Game
- [ ] Viết xong 1-page GDD (`capstone/GDD.md`)
- [ ] Hoàn thành Vertical Slice (1 màn/vòng lặp chơi được hoàn chỉnh)
- [ ] Playtest & sửa bug
- [ ] Export & phát hành bản v1.0!

---

## Nhật ký Học tập (Devlog)

| Ngày | Giai đoạn | Việc đã làm / Bài học rút ra |
| :--- | :--- | :--- |
| YYYY-MM-DD | Stage 00 | Khởi tạo repo `godot-mastery` và bắt đầu hành trình học Godot 4. |
