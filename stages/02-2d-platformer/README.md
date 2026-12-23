# Stage 02 — 2D Action Platformer & Game Feel

> **Thời lượng dự kiến**: 2 tuần  
> **Tiền đề**: Đã hoàn thành Stage 01 và 5 bài tập *Neon Dodge*.  
> **Mini-Project mục tiêu**: *Precision 2D Platformer* (`project/` — sẽ khởi tạo khi bạn bước vào Stage 02).

---

## Kiến thức Cốt lõi

1. **Level Building với `TileMapLayer`** (Godot 4.3+ — thay thế cho `TileMap` cũ):
   - Auto-tiling (Terrains), Physics layers cho mặt đất/gai/nền một chiều (`one_way_collision`).
2. **Platformer Physics & Game Feel ("Juice")**:
   - Trọng lực khác nhau khi nhảy lên vs rơi xuống (`fall_gravity > jump_gravity`).
   - **Coyote Time** (cho phép nhảy trong ~0.1s sau khi vừa bước ra khỏi mép vực).
   - **Jump Buffering** (nhấn nhảy trước khi chạm đất ~0.1s vẫn kích hoạt nhảy ngay khi tiếp đất).
   - **Variable Jump Height** (thả phím nhảy sớm → cắt vận tốc Y để nhảy thấp).
   - **Squash & Stretch** bằng `Tween`, **Hitstop**, **Camera2D** (smoothing, limits, screen shake).
3. **Node-based Finite State Machine (FSM)**:
   - Tách logic Player thành `IdleState`, `RunState`, `JumpState`, `FallState`, `DashState`, `HurtState`.
4. **Audio & Particles**:
   - `GPUParticles2D` cho bụi chân khi nhảy/tiếp đất.
   - `AudioStreamPlayer2D`, Audio Buses (`Master`, `BGM`, `SFX`) và biến thiên pitch nhẹ để âm thanh tự nhiên.

---

## Mastery Check (Tiêu chí Hoàn thành)
- [ ] Xây dựng được ít nhất 2 màn chơi với `TileMapLayer`, checkpoint và gai/vực.
- [ ] Player có Coyote Time, Jump Buffer và Variable Jump Height chơi mượt tay.
- [ ] Toàn bộ trạng thái nhân vật quản lý bằng **Node-based FSM** (thêm trạng thái `WallSlideState` không làm vỡ các state cũ).
