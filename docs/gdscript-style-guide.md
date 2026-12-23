# Typed GDScript Style Guide (Godot 4)

Quy ước viết code GDScript chuẩn production xuyên suốt repo `godot-mastery`. Tuân thủ nghiêm ngặt giúp Godot tối ưu hiệu năng thực thi, gợi ý autocomplete chính xác và bắt bug ngay lúc viết code thay vì lúc chạy game.

---

## 1. Quy tắc Đặt tên (Naming Conventions)

| Thành phần | Quy ước | Ví dụ |
| :--- | :--- | :--- |
| File & Thư mục | `snake_case` | `player_controller.gd`, `main_menu.tscn` |
| Class (`class_name`) & Node | `PascalCase` | `class_name HealthComponent`, `CollisionShape2D` |
| Biến, hàm, tham số, signal | `snake_case` | `max_speed`, `take_damage()`, `health_changed` |
| Hằng số (`const`) & Enum values | `CONSTANT_CASE` | `const GRAVITY: float = 980.0`, `State.IDLE` |
| Enum name | `PascalCase` | `enum State { IDLE, MOVE, JUMP }` |
| Biến / hàm nội bộ (private) | `_leading_underscore` | `var _is_invincible: bool = false`, `func _apply_friction()` |
| Signal handler | `_on_<node_name>_<signal_name>` | `func _on_hurtbox_area_entered(area: Area2D) -> void:` |

---

## 2. Static Typing Bắt buộc (Strict Typing)

Luôn khai báo kiểu rõ ràng cho **mọi biến, tham số, kiểu trả về và mảng (`Array[T]`)**:

```gdscript
# GOOD
@export var move_speed: float = 320.0
var _score: int = 0
var _enemies: Array[Node2D] = []

func calculate_damage(base_damage: int, multiplier: float) -> int:
	return roundi(float(base_damage) * multiplier)

# BAD (untyped — tránh dùng)
@export var move_speed = 320.0
var _score = 0
func calculate_damage(base_damage, multiplier):
	return base_damage * multiplier
```

> **Mẹo dùng `:=` (Type Inference)**: Chỉ dùng `:=` khi vế phải có kiểu hoàn toàn rõ ràng (`var direction := Input.get_vector(...)`). Tránh dùng `:=` với kết quả trả về kiểu `Variant` (như lấy phần tử từ `Dictionary` chưa định kiểu hoặc `instantiate()` không ép kiểu).

```gdscript
# Ép kiểu rõ ràng khi instantiate PackedScene
var hazard := hazard_scene.instantiate() as Hazard
```

---

## 3. Thứ tự Khai báo Chuẩn trong một File `.gd`

Giữ bố cục nhất quán trong mọi script giúp bạn đọc lại code sau 6 tháng vẫn hiểu ngay trong 5 giây:

```gdscript
@tool # (Chỉ dùng khi script cần chạy trong Editor)
class_name Player
extends CharacterBody2D
## Brief docstring describing the responsibility of this class.

# 1. Signals
signal hit
signal health_changed(current: int, maximum: int)

# 2. Enums
enum State { IDLE, MOVE, DASH }

# 3. Constants
const DEFAULT_SPEED: float = 320.0

# 4. Exported variables (nhóm bằng @export_group / @export_category nếu nhiều)
@export_group("Movement")
@export var max_speed: float = DEFAULT_SPEED
@export var acceleration: float = 1800.0

# 5. Public variables
var is_alive: bool = true

# 6. Private variables
var _current_state: State = State.IDLE

# 7. @onready node references
@onready var _collision_shape: CollisionShape2D = $CollisionShape2D
@onready var _dash_timer: Timer = $DashTimer


# 8. Built-in virtual lifecycle methods (_init, _enter_tree, _ready, _process, _physics_process, _unhandled_input)
func _ready() -> void:
	_dash_timer.timeout.connect(_on_dash_timer_timeout)


func _physics_process(delta: float) -> void:
	_handle_movement(delta)


# 9. Public methods
func take_hit() -> void:
	if not is_alive:
		return
	is_alive = false
	hit.emit()


# 10. Private methods & signal callbacks
func _handle_movement(delta: float) -> void:
	pass


func _on_dash_timer_timeout() -> void:
	pass
```

---

## 4. Bật Strict Warnings trong Project Settings

Trong mọi project Godot 4 thuộc repo này, hãy đảm bảo các mục sau được bật thành **Warn** hoặc **Error** tại `Project → Project Settings → Debug → GDScript`:

- `untyped_declaration` → **Warn** (hoặc **Error**)
- `inferred_declaration` → **Warn**
- `unsafe_property_access` → **Warn**
- `unsafe_method_access` → **Warn**
- `unused_variable` / `unused_parameter` / `unused_signal` → **Warn**

---

## 5. Những thói quen tốt cần giữ

- **Indentation**: Luôn dùng **Tab** (chuẩn chính thức của Godot Editor).
- **Guard Clauses**: Dùng `return` sớm thay vì lồng `if` sâu nhiều tầng.
- **Unique Names (`%NodeName`)**: Trong cùng một Scene, ưu tiên `%ScoreLabel` thay vì đường dẫn mong manh kiểu `$MarginContainer/VBoxContainer/HBoxContainer/ScoreLabel`.
- **Không dùng `get_node("/root/...")` tùy tiện**: Truyền tham chiếu qua `@export`, hoặc dùng Signal để giao tiếp lên trên.
