# 02 — Typed GDScript cho Lập trình viên

GDScript có cú pháp gần giống Python (dùng thụt lề bằng Tab), nhưng được thiết kế riêng cho Game Engine và **hỗ trợ Static Typing mạnh mẽ** trong Godot 4. Nếu bạn đã biết JS/TS, Python, hoặc C#, bạn chỉ cần 15 phút để nắm toàn bộ những điểm cốt lõi.

---

## 1. Kiểu tĩnh (Static Typing) & Type Inference

Luôn ghi rõ kiểu cho biến, tham số và kiểu trả về — vừa chạy nhanh hơn trong VM của Godot, vừa tránh lỗi `null` khó tìm:

```gdscript
class_name Player
extends CharacterBody2D

const MAX_HEALTH: int = 100

var health: int = MAX_HEALTH
var move_speed: float = 320.0
var player_name: String = "Hero"
var velocity_dir: Vector2 = Vector2.ZERO
var inventory: Array[String] = [] # Typed Array!

func take_damage(amount: int) -> void:
	health = maxi(health - amount, 0)

func is_dead() -> bool:
	return health <= 0
```

> **Lưu ý về phép chia số nguyên**: Trong GDScript, `5 / 2` trả về `2` (integer division, giống C#/Java, khác Python 3!). Muốn chia số thực hãy viết `5.0 / 2.0` hoặc `float(a) / float(b)`.

---

## 2. `@export` — Biến tinh chỉnh trực tiếp trong Inspector

`@export` giống `[SerializeField]` trong Unity — giúp bạn chỉnh thông số game ngay trên giao diện Inspector mà không cần sửa code, đồng thời mỗi instance của Scene có thể có giá trị khác nhau:

```gdscript
@export var move_speed: float = 360.0
@export_range(0.1, 5.0, 0.1) var spawn_interval: float = 0.8
@export var hazard_scene: PackedScene
@export var accent_color: Color = Color(0.2, 0.9, 1.0)
```

---

## 3. `@onready` — Tham chiếu Node con an toàn

Khi script vừa được khởi tạo (`_init`), các Node con trong Scene Tree **chưa sẵn sàng**. Nếu bạn gán `var timer = $SpawnTimer` ở cấp class, nó sẽ lỗi `null`.

Dùng `@onready` để Godot tự gán tham chiếu ngay trước khi `_ready()` chạy:

```gdscript
@onready var _spawn_timer: Timer = $SpawnTimer
@onready var _score_label: Label = %ScoreLabel # Scene Unique Name (khuyên dùng!)
```

> **Scene Unique Name (`%NodeName`)**: Chuột phải vào một Node trong Scene → chọn **Access as Unique Name**. Từ đó bạn truy cập bằng `%NodeName` dù sau này có di chuyển Node đó vào sâu trong 5 lớp container UI khác nhau!

---

## 4. Signals & Callables (Observer Pattern tích hợp sẵn)

Signal là trái tim giao tiếp trong Godot 4. Signal và hàm đều là đối tượng hạng nhất (`Signal` & `Callable`):

```gdscript
# 1. Khai báo signal (ở đầu file)
signal hit
signal score_changed(new_score: int)

# 2. Phát signal (emit)
func _die() -> void:
	hit.emit()

# 3. Lắng nghe signal từ Scene cha
func _ready() -> void:
	player.hit.connect(_on_player_hit)

func _on_player_hit() -> void:
	print("Player was hit!")
```

Bạn cũng có thể dùng **Lambda** (hàm ẩn danh) cho các callback cực ngắn:
```gdscript
restart_button.pressed.connect(func() -> void:
	restart_requested.emit()
)
```

---

## 5. `await` — Bất đồng bộ không chặn Main Thread

GDScript hỗ trợ `await` trên bất kỳ `Signal` hoặc coroutine nào (rất giống `async/await` trong JS/C#):

```gdscript
func flash_hit() -> void:
	modulate = Color.RED
	await get_tree().create_timer(0.12).timeout
	modulate = Color.WHITE
```

> **Cảnh báo quan trọng**: Nếu Node bị `queue_free()` trong lúc đang `await`, phần code sau `await` có thể gặp lỗi nếu truy cập Node đã bị xóa. Với hiệu ứng đơn giản, ưu tiên dùng `create_tween()` vì Tween tự gắn vòng đời theo Node.

---

## 6. `match` — Pattern Matching cực gọn

Thay cho `switch` trong C#/JS, `match` không bị fall-through và hỗ trợ match nhiều giá trị hoặc mảng:

```gdscript
enum GameState { MENU, PLAYING, GAME_OVER }
var _state: GameState = GameState.MENU

func _handle_state(state: GameState) -> void:
	match state:
		GameState.MENU:
			_show_menu()
		GameState.PLAYING:
			_start_gameplay()
		GameState.GAME_OVER:
			_show_game_over()
```

---

## 7. Những cái bẫy hay gặp (Pitfalls)

1. **Quên dùng `queue_free()`**: Luôn dùng `queue_free()` thay vì `free()` để xóa Node an toàn vào cuối frame (tránh crash khi Physics đang xử lý va chạm).
2. **Dùng `get_node()` / `$` trong `_process()`**: Tìm node mỗi frame rất tốn tài nguyên — hãy cache vào `@onready var`.
3. **Biến `Array` / `Dictionary` trên `@export` chia sẻ giữa các instance**: Khi gán mặc định `@export var items: Array[String] = []` và sửa trực tiếp, cẩn thận với `Resource` dùng chung (cần `duplicate()` nếu muốn mỗi instance có bản sao riêng).
4. **Không ép kiểu sau `instantiate()`**: `var obj := scene.instantiate() as MyClass` giúp editor kiểm tra lỗi chính tả tên hàm/biến ngay lập tức.
