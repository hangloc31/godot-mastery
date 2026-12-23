# 01 — Godot Mental Model

Nếu bạn đến từ Web (React/Vue), Backend, hay OOP truyền thống (Java/C#), điều quan trọng nhất để học Godot nhanh gấp 3 lần là **hiểu đúng mô hình tư duy (Mental Model)** của Godot thay vì cố ép cách nghĩ của framework cũ vào engine.

---

## 1. Mọi thứ đều là một Cây (The Scene Tree)

Trong Godot, game đang chạy là một cây các **Node** gọi là **Scene Tree** (rất giống DOM Tree trên trình duyệt web):

```text
Root (Window)
└── Main (Node2D)
    ├── Player (CharacterBody2D)
    │   ├── Visual (Polygon2D)
    │   └── CollisionShape2D
    ├── SpawnTimer (Timer)
    └── HUD (CanvasLayer)
        └── ScoreLabel (Label)
```

- Mỗi **Node** làm **một việc rất nhỏ và rõ ràng**:
  - `Sprite2D` / `Polygon2D`: chỉ lo vẽ hình.
  - `CollisionShape2D`: chỉ lo định nghĩa hình dạng va chạm.
  - `Timer`: chỉ lo đếm ngược và phát tín hiệu khi hết giờ.
  - `AudioStreamPlayer2D`: chỉ lo phát âm thanh tại một vị trí 2D.
  - `CharacterBody2D`: lo di chuyển và trượt theo vật cản.
- **Một Node chỉ có thể gắn tối đa 1 Script (`.gd`)**. Đây là khác biệt lớn so với Unity (1 GameObject gắn nhiều MonoBehaviour). Ở Godot, muốn thêm hành vi mới → bạn **thêm Node con**!

---

## 2. Scene là gì? (Component / Prefab)

Một **Scene** (`.tscn`) đơn giản chỉ là **một nhánh cây các Node đã được lưu thành file** để tái sử dụng:
- `player.tscn` là một Scene.
- `hazard.tscn` là một Scene.
- `hud.tscn` là một Scene.
- `main.tscn` là một Scene lớn hơn chứa các instance của `player.tscn` và `hud.tscn`.

> **Tư duy React/Vue**: Hãy coi mỗi `.tscn` giống hệt một **Reusable Component**. Một Scene tốt phải **độc lập (self-contained)** — bạn mở `player.tscn` và bấm `F6` (Run Current Scene), nhân vật phải chạy được mà không bị crash vì thiếu `Main`!

---

## 3. Composition over Inheritance

Khi bạn muốn tạo `Player`, `Boss`, và `DestructibleCrate` đều có máu (HP):
- **Cách cũ (Inheritance)**: Tạo `Entity` → `LivingEntity` → `DamageableEntity` → kế thừa sâu, cực khó sửa.
- **Cách của Godot (Composition)**: Tạo 1 Scene nhỏ `health_component.tscn` (`Node` + `health_component.gd`). Bất kỳ Scene nào cần máu chỉ cần kéo thả `health_component.tscn` làm Node con.

---

## 4. Hệ tọa độ 2D trong Godot (Đừng bất ngờ!)

Khác với toán học cấp 3 (trục Y hướng lên), hệ tọa độ 2D trong Godot (và hầu hết các engine 2D / màn hình máy tính) có:
- Gốc `(0, 0)` ở **góc trên cùng bên trái** màn hình.
- Trục **+X** hướng sang **phải**.
- Trục **+Y** hướng **xuống dưới**.
- Góc xoay dương (`rotation > 0`) xoay theo **chiều kim đồng hồ** (đơn vị: **radian**, không phải độ — dùng `deg_to_rad()` nếu muốn viết theo độ).

```text
(0, 0) ────────► +X (Vector2.RIGHT = (1, 0))
  │
  │
  ▼
 +Y (Vector2.DOWN = (0, 1))
```

Vì vậy:
- Nhảy lên trên là đặt `velocity.y < 0` (số âm!).
- Trọng lực kéo xuống là cộng `velocity.y += gravity * delta` (số dương!).

---

## 5. Tài nguyên (Resources — `.tres`)

Bên cạnh `Node`, trụ cột thứ hai của Godot là **`Resource`**:
- `Node` làm **hành vi** (nằm trong Scene Tree, có `_process`, xử lý logic thời gian thực).
- `Resource` giữ **dữ liệu** (Texture, AudioStream, Shape2D, Theme, hoặc Custom Data như `WeaponData`, `EnemyStats`).
- `Resource` được **chia sẻ theo tham chiếu (shared by reference)** trong bộ nhớ — 100 con slime dùng chung 1 `CircleShape2D` và 1 `slime_stats.tres` mà không tốn nhân bản RAM!
