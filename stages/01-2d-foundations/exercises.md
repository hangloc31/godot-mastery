# Exercises — 5 Bài tập Nâng cấp *Neon Dodge*

Đừng chỉ đọc code mẫu rồi chuyển sang Stage 02! Cách duy nhất để kiến thức biến thành phản xạ là **tự tay mở rộng** mini-project `stages/01-2d-foundations/project/` qua 5 thử thách tăng dần dưới đây.

> **Gợi ý Git**: Hãy tạo một nhánh mới (ví dụ `git checkout -b practice/stage-01`) để tự do thử nghiệm mà vẫn dễ so sánh lại bản gốc khi cần.

---

## Bài tập 1: Cơ chế Dash (Input + Timer + State nhỏ)
**Mục tiêu**: Cho phép người chơi bấm `Space` hoặc `Shift` để lướt nhanh một đoạn ngắn nhằm né các pha khó.

**Yêu cầu kỹ thuật**:
1. Thêm action `dash` vào **Project Settings → Input Map** (gán phím `Space` và `Shift`).
2. Trong `player.gd`, thêm `@export var dash_speed: float = 850.0`, `dash_duration: float = 0.15`, `dash_cooldown: float = 1.2`.
3. Khi bấm `dash` và không trong thời gian cooldown:
   - Tăng tốc theo hướng đang di chuyển trong `dash_duration` giây.
   - Đổi màu nhân vật sang màu vàng sáng trong lúc dash, và trở về màu xanh khi hết dash.
   - *(Nâng cao)* Cho nhân vật tạm thời **bất tử (invincible)** trong suốt `0.15s` đang dash (i-frames).

---

## Bài tập 2: Difficulty Scaling (Độ khó tăng dần theo thời gian)
**Mục tiêu**: Game khởi đầu dễ chịu để làm quen, nhưng càng sống lâu càng căng thẳng.

**Yêu cầu kỹ thuật**:
1. Trong `main.gd`, theo dõi thời gian sống sót `_elapsed_time`.
2. Cứ mỗi 10 giây, giảm `SpawnTimer.wait_time` đi `0.08` giây (nhưng giới hạn tối thiểu `min_spawn_interval = 0.22` bằng `maxf()` để game không bất khả thi).
3. Tăng nhẹ dải tốc độ bay (`hazard_speed_min` / `hazard_speed_max`) theo `_elapsed_time`.
4. Đảm bảo khi **Restart**, toàn bộ thông số độ khó được reset về mức ban đầu!

---

## Bài tập 3: Collectible Orbs & Điểm thưởng (Scene mới + Collision Layer mới)
**Mục tiêu**: Khuyến khích người chơi di chuyển chủ động thay vì đứng nép một góc.

**Yêu cầu kỹ thuật**:
1. Trong `Project Settings → Layer Names → 2D Physics`, thêm Layer 4 tên là `collectible`.
2. Tạo một Scene mới `scenes/collectible/orb.tscn` (gốc `Area2D`, hình thoi màu vàng/xanh lá bằng `Polygon2D`, `collision_layer = 8` [Layer 4], `collision_mask = 1` [Layer 1]).
3. Khi `Player` chạm vào Orb: phát signal `collected(bonus_points: int)` và gọi `queue_free()`.
4. Trong `main.gd`, cứ mỗi 4 giây spawn 1 Orb ở vị trí ngẫu nhiên trong vùng an toàn của màn hình, nối signal `collected` để cộng thêm `+10` điểm vào Score!

---

## Bài tập 4: Game Feel đầu tiên — Screen Shake & Hit Flash (`Tween`)
**Mục tiêu**: Trải nghiệm cảm giác "Juice" giúp va chạm có trọng lượng hơn hẳn.

**Yêu cầu kỹ thuật**:
1. Thêm node `Camera2D` vào `main.tscn` đặt ở giữa màn hình `(640, 360)`.
2. Khi Player bị trúng Hazard:
   - Dùng `create_tween()` rung nhẹ `camera.offset` trong `0.25s` rồi đưa về `Vector2.ZERO`.
   - Làm nhấp nháy nền màn hình (`ColorRect`) sang màu đỏ nhạt trong `0.15s` bằng `Tween`.

---

## Bài tập 5: Lưu High Score Bền vững (`ConfigFile` & `user://`)
**Mục tiêu**: Đóng game mở lại vẫn nhớ kỷ lục điểm cao nhất của bạn.

**Yêu cầu kỹ thuật**:
1. Dùng lớp `ConfigFile` có sẵn trong Godot 4 để lưu/đọc file tại đường dẫn `"user://neon_dodge_save.cfg"`.
2. Khi Game Over, nếu `current_score > high_score`, cập nhật `high_score` và lưu xuống đĩa.
3. Hiển thị thêm `Best: XX` ngay cạnh `Score: XX` trên `HUD`.

---

## Checklist tự kiểm tra sau 5 bài tập
- [ ] Không có bất kỳ cảnh báo vàng nào trong tab **Debugger → Errors** khi bật strict typing.
- [ ] Không sử dụng `get_parent()` để gọi ngược lên `Main`.
- [ ] Mở `player.tscn` bấm `F6` vẫn chạy độc lập không crash.
- [ ] Đã đánh dấu hoàn thành các mục tương ứng trong [PROGRESS.md](../../PROGRESS.md).
