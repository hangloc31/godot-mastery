# 01 — Game Loop & 2D Movement

Trong ứng dụng web hoặc backend, code chỉ chạy khi có request hoặc sự kiện click. Trong game, mọi thứ chạy trong một **vòng lặp vô tận (Game Loop)** hàng chục đến hàng trăm lần mỗi giây.

---

## 1. `_process(delta)` vs `_physics_process(delta)`

Godot cung cấp hai vòng lặp cập nhật chính:

| Hàm | Tần suất chạy | Khi nào dùng? |
| :--- | :--- | :--- |
| `_process(delta: float)` | Mỗi **render frame** (60 FPS → `delta ≈ 0.0167s`, 144 FPS → `delta ≈ 0.0069s`) | Cập nhật UI, hiệu ứng hình ảnh, xoay trang trí, tính giờ |
| `_physics_process(delta: float)` | **Cố định** (mặc định 60 Hz → `delta = 1/60s`) | Di chuyển `CharacterBody2D`, áp lực vật lý, kiểm tra va chạm |

### Tại sao phải nhân với `delta`?
Nếu bạn viết `position.x += 5`, máy chạy 144 FPS sẽ chạy nhanh gấp **2.4 lần** máy chạy 60 FPS!  
Khi viết `position.x += speed * delta` (với `speed = 300.0` pixel/giây), cả máy 60 FPS lẫn 144 FPS đều đi được đúng **300 pixel mỗi giây**.

---

## 2. Đọc Input Chuẩn với `Input.get_vector()`

Một lỗi kinh điển của người mới làm game Top-Down là đọc từng trục riêng rồi quên chuẩn hóa (normalize):
- Đi ngang `(1, 0)` có độ dài `1.0`.
- Đi chéo `(1, 1)` có độ dài $\sqrt{1^2 + 1^2} \approx 1.414$ → nhân vật đi chéo nhanh hơn 41%!

Trong Godot 4, dùng **`Input.get_vector()`** giải quyết cả bàn phím, analog joystick và tự động chuẩn hóa độ dài về tối đa `1.0` trong 1 dòng duy nhất:

```gdscript
var input_direction: Vector2 = Input.get_vector(
	"move_left",
	"move_right",
	"move_up",
	"move_down"
)
```

---

## 3. Di chuyển Mượt với `CharacterBody2D` (Acceleration & Friction)

Thay vì gán cứng `velocity = input_direction * max_speed` (tạo cảm giác cứng như robot), hãy dùng `Vector2.move_toward()` để có gia tốc khi bắt đầu chạy và ma sát khi dừng lại:

```gdscript
func _physics_process(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)

	if input_direction != Vector2.ZERO:
		velocity = velocity.move_toward(input_direction * max_speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	move_and_slide()
```

### Lưu ý cực quan trọng về `move_and_slide()`
- Bạn **KHÔNG** nhân `velocity` với `delta` trước khi gọi `move_and_slide()` — vì bản thân `move_and_slide()` bên trong Godot đã tự nhân `delta` rồi!
- Bạn chỉ nhân `delta` khi thay đổi vận tốc (`acceleration * delta`, `friction * delta`, `gravity * delta`).

---

## 4. Giữ Nhân vật trong Khung hình (Clamping)

Trong *Neon Dodge*, để nhân vật không chạy ra khỏi màn hình chơi, chúng ta dùng `Vector2.clamp()` kết hợp kích thước Viewport:

```gdscript
var viewport_size: Vector2 = get_viewport_rect().size
var margin: float = 24.0
global_position = global_position.clamp(
	Vector2(margin, margin),
	viewport_size - Vector2(margin, margin)
)
```

Hãy mở file `stages/01-2d-foundations/project/scenes/player/player.gd` để xem cách toàn bộ logic trên được tổ chức gọn gàng bằng Typed GDScript!
