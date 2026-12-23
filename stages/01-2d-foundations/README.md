# Stage 01 — 2D Foundations & Core Game Loop

> **Thời lượng dự kiến**: 1 tuần  
> **Mini-Project**: **Neon Dodge** (`stages/01-2d-foundations/project/`) — Game 2D Top-Down Arena Survival chạy ngay trong Godot 4 không cần asset ngoài.

---

## Mục tiêu Học tập

Kết thúc Stage 01, bạn sẽ nắm vững toàn bộ xương sống của một game 2D thực thụ:
- Phân biệt rõ `_process()` và `_physics_process()`, hiểu sâu `delta` time và chuyển động độc lập FPS.
- Xây dựng nhân vật di chuyển 8 hướng mượt mà bằng `CharacterBody2D`, `Input.get_vector()`, acceleration và friction.
- Thiết kế hệ thống va chạm chuẩn bằng `Area2D`, Collision Layers & Masks.
- Áp dụng triệt để nguyên tắc **"Call Down, Signal Up"** để tách rời `Main`, `Player`, `Hazard` và `HUD`.
- Spawn thực thể động (`PackedScene.instantiate()`), dùng `Timer` + `Path2D`/`PathFollow2D`, và tự hủy node ngoài màn hình (`VisibleOnScreenNotifier2D`) tránh rò rỉ bộ nhớ.

---

## Danh sách Bài học & Thực hành

1. [01 — Game Loop & 2D Movement](01-game-loop-and-movement.md)
2. [02 — Physics, Collisions & Signals](02-physics-collisions-and-signals.md)
3. [03 — Spawning, Timers & UI (HUD)](03-spawning-timers-and-ui.md)
4. [Exercises — 5 Bài tập Nâng cấp Neon Dodge](exercises.md)

---

## Cách Mở & Chạy Mini-Project *Neon Dodge*

1. Mở **Godot 4** (Project Manager).
2. Chọn **Import** → trỏ tới file `stages/01-2d-foundations/project/project.godot`.
3. Nhấn **F5** (hoặc nút Play góc trên phải) để chơi thử:
   - Di chuyển: `WASD` hoặc phím mũi tên.
   - Né các khối neon đỏ lao qua màn hình; điểm tăng theo thời gian sống sót.
   - Khi Game Over: bấm nút **Restart** hoặc nhấn phím `R` / `Enter` / `Space`.
4. Thử mở riêng `scenes/player/player.tscn` và nhấn **F6** (Run Current Scene) — bạn sẽ thấy Player vẫn chạy độc lập được hoàn toàn mà không bị lỗi vì không phụ thuộc vào `Main`!
