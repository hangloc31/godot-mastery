# Godot 4 Cheatsheet (Tra cứu Nhanh)

Tài liệu tóm gọn những thứ bạn sẽ tra lại nhiều nhất khi làm game bằng Godot 4.

---

## 1. Vòng đời của một Node (Node Lifecycle)

Thứ tự thực thi khi một Scene được thêm vào Scene Tree:

1. `_init()` — Constructor trong bộ nhớ (chưa vào Tree, chưa có con).
2. `_enter_tree()` — Node vừa được gắn vào Scene Tree (chạy từ **Cha → Con**).
3. `_ready()` — Node và **tất cả con của nó** đã vào Tree xong (chạy từ **Con → Cha**). Các biến `@onready` được gán ngay trước `_ready()`.
4. `_process(delta: float)` — Chạy mỗi **render frame** (tốc độ phụ thuộc FPS: 60/120/144 Hz). Dùng cho UI, hiệu ứng hình ảnh, input không liên quan vật lý.
5. `_physics_process(delta: float)` — Chạy theo **fixed timestep** (mặc định 60 lần/giây, `delta` cố định ~`0.0167s`). **Luôn dùng cho di chuyển PhysicsBody và va chạm**.
6. `_exit_tree()` — Node rời khỏi Scene Tree (trước khi `queue_free()` dọn khỏi bộ nhớ).

---

## 2. Bảng Chọn Physics Node (2D & 3D)

| Nhu cầu thực tế | Node 2D | Node 3D | Ghi chú |
| :--- | :--- | :--- | :--- |
| Nhân vật điều khiển bằng code (Player, Enemy) | `CharacterBody2D` | `CharacterBody3D` | Gán `velocity`, gọi `move_and_slide()` trong `_physics_process` |
| Tường, sàn, nền cố định không di chuyển | `StaticBody2D` | `StaticBody3D` | Nhẹ nhất, không tốn tính toán lực |
| Vật thể bay/lăn theo vật lý thực (thùng, bóng, ragdoll) | `RigidBody2D` | `RigidBody3D` | Dùng `apply_impulse()` / `apply_force()`, không gán `position` trực tiếp |
| Bệ di chuyển (Moving Platform, thang máy) | `AnimatableBody2D` | `AnimatableBody3D` | Đẩy được `CharacterBody` đi theo mượt mà |
| Vùng cảm biến (nhặt xu, đạn, hitbox, cửa chuyển màn) | `Area2D` | `Area3D` | Không cản vật lý, chỉ phát signal `body_entered` / `area_entered` |

---

## 3. Collision Layer vs Collision Mask

Đây là khái niệm cực dễ nhầm cho người mới. Hãy nhớ câu thần chú 2 dòng:

- **Layer (Tôi là ai?)**: Vật thể này **nằm trên** lớp vật lý nào.
- **Mask (Tôi nhìn thấy / va chạm với ai?)**: Vật thể này **quét và tương tác** với lớp nào.

**Ví dụ cho game 2D (*Neon Dodge*)**:
- Layer `1`: `player`
- Layer `2`: `hazard`
- Layer `3`: `world`

| Node | Layer | Mask | Kết quả |
| :--- | :--- | :--- | :--- |
| `Player` (`CharacterBody2D`) | `1 (player)` | `3 (world)` | Chặn bởi tường, không bị đạn đẩy lùi vật lý |
| `Hazard` (`Area2D`) | `2 (hazard)` | `1 (player)` | Phát hiện va chạm với Player (`body_entered`), xuyên qua nhau mà không tự va vào Hazard khác |

---

## 4. Nguyên tắc Vàng: "Call Down, Signal Up"

```
       Main (Scene Cha)
        │           ▲
   Call │           │ Signal
  (hàm) │           │ (sự kiện)
        ▼           │
      Player (Scene Con)
```

- **Call Down**: Cha biết Con tồn tại → Cha có thể gọi trực tiếp hàm của Con (`player.reset(spawn_pos)`).
- **Signal Up**: Con **KHÔNG NÊN** biết Cha là ai (`get_parent().game_over()` là anti-pattern!) → Con chỉ phát Signal (`hit.emit()`), còn Cha lắng nghe và quyết định xử lý.
- **Lợi ích**: Bạn có thể chạy riêng `player.tscn` bằng `F6` (Run Current Scene) để test độc lập mà không bị crash!

---

## 5. Snippet hay dùng nhất

### Di chuyển 8 hướng chuẩn (Top-Down)
```gdscript
var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
velocity = velocity.move_toward(direction * max_speed, acceleration * delta)
move_and_slide()
```

### Instantiate một Scene
```gdscript
@export var enemy_scene: PackedScene

func _spawn_enemy(spawn_position: Vector2) -> void:
	var enemy := enemy_scene.instantiate() as Node2D
	enemy.global_position = spawn_position
	add_child(enemy)
```

### Kết nối Signal bằng code (Godot 4 syntax)
```gdscript
# Connect
player.hit.connect(_on_player_hit)

# Connect one-shot (chỉ chạy 1 lần rồi tự ngắt)
timer.timeout.connect(_on_timeout, CONNECT_ONE_SHOT)

# Await một signal bất đồng bộ
await get_tree().create_timer(1.5).timeout
```

### Tạo Tween mượt mà (hiệu ứng scale/màu/vị trí)
```gdscript
var tween: Tween = create_tween()
tween.tween_property(self, "scale", Vector2(1.2, 0.8), 0.08)
tween.tween_property(self, "scale", Vector2.ONE, 0.12).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
```
