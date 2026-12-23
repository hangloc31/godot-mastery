# 03 — Spawning, Timers & UI (HUD)

Một game hoàn chỉnh cần vòng lặp đầy đủ: **Chơi → Sinh thử thách liên tục → Tính điểm → Thua (Game Over) → Chơi lại (Restart)**.

---

## 1. Instancing Scene động (`PackedScene`)

Thay vì đặt sẵn 50 kẻ địch trên màn hình, bạn lưu 1 bản thiết kế (`hazard.tscn`), truyền vào `Main` qua `@export var hazard_scene: PackedScene`, và tạo bản sao mỗi khi `SpawnTimer` hết giờ:

```gdscript
@export var hazard_scene: PackedScene

func _spawn_hazard() -> void:
	if hazard_scene == null:
		return

	var hazard := hazard_scene.instantiate() as Hazard
	# Cấu hình vị trí, hướng bay, tốc độ...
	hazard.global_position = spawn_pos
	hazard.setup(direction, speed)
	_hazards_container.add_child(hazard)
```

> **Mẹo kiến trúc**: Tạo một node `Node2D` trống tên `Hazards` trong `Main` để chứa tất cả các `Hazard` được sinh ra. Khi Restart game, bạn chỉ cần duyệt xóa con của `Hazards`:
> ```gdscript
> for child: Node in _hazards_container.get_children():
> 	child.queue_free()
> ```
> Sạch sẽ, không lo xóa nhầm `Player` hay `HUD`!

---

## 2. Dùng `Path2D` + `PathFollow2D` để Spawn quanh viền màn hình

Một kỹ thuật cực hay và rất "Godot" để sinh vật thể ngẫu nhiên dọc theo 4 cạnh màn hình mà không cần viết hàng chục dòng `if/else` tính tọa độ:

1. Thêm node `Path2D` vẽ 4 điểm góc của khung `1280x720` tạo thành hình chữ nhật khép kín.
2. Thêm node con `PathFollow2D` bên dưới `Path2D`.
3. Mỗi lần spawn, chỉ cần random `progress_ratio` từ `0.0` đến `1.0`:

```gdscript
_spawn_location.progress_ratio = randf()
var spawn_pos: Vector2 = _spawn_location.global_position
```

Sau đó lấy vector hướng từ `spawn_pos` về phía `Player` (cộng thêm một góc lệch ngẫu nhiên nhẹ `randf_range(-0.35, 0.35)` radian để tạo sự đa dạng)!

---

## 3. Dọn dẹp bộ nhớ với `VisibleOnScreenNotifier2D`

Nếu mỗi giây bạn spawn 2 `Hazard` và không bao giờ xóa chúng khi bay ra khỏi màn hình, sau 10 phút game sẽ có **1,200 node bay ngoài vũ trụ** làm chậm máy.

Giải pháp chuẩn: gắn node `VisibleOnScreenNotifier2D` làm con của `Hazard`, và kết nối signal `screen_exited`:

```gdscript
@onready var _screen_notifier: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

func _ready() -> void:
	_screen_notifier.screen_exited.connect(_on_screen_exited)

func _on_screen_exited() -> void:
	queue_free()
```

---

## 4. Xây dựng HUD với `CanvasLayer` & `Control` Anchors

Tại sao UI luôn đặt bên trong một **`CanvasLayer`**?
- Mọi thứ trong `CanvasLayer` vẽ ở một lớp riêng đè lên trên thế giới game (không bị `Camera2D` di chuyển kéo lệch theo nhân vật).
- Bên trong `CanvasLayer`, dùng các node `Control` (`MarginContainer`, `VBoxContainer`, `CenterContainer`, `Label`, `Button`) với **Layout Anchors** (`Full Rect`, `Top Left`, `Center`) để giao diện tự co giãn đẹp ở mọi độ phân giải.

Hãy mở `stages/01-2d-foundations/project/scenes/ui/hud.tscn` và `hud.gd` để xem cách tách sạch UI khỏi logic gameplay.
