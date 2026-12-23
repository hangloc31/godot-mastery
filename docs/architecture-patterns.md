# Godot 4 Architecture Patterns

Khi game nhỏ (100 dòng code), viết mọi thứ vào một script vẫn chạy. Nhưng khi game lớn lên (nhiều loại quái, vũ khí, trạng thái, màn chơi), **kiến trúc sạch** là thứ phân biệt giữa một dự án bị bỏ dở và một game phát hành được.

Dưới đây là 5 mẫu kiến trúc cốt lõi bạn sẽ áp dụng xuyên suốt từ Stage 02 đến Capstone.

---

## 1. Composition over Inheritance (Component Pattern)

Thay vì xây cây kế thừa sâu và cứng nhắc (`Entity → LivingEntity → DamageableEntity → Enemy → FlyingEnemy`), hãy tách từng hành vi thành một **Component Node** độc lập rồi ghép lại trong Scene Tree:

```text
Goblin (CharacterBody2D)
├── Visuals (Sprite2D / Polygon2D)
├── CollisionShape2D
├── HealthComponent (Node)       # Quản lý HP, signal died & health_changed
├── HurtboxComponent (Area2D)    # Nhận sát thương -> gọi HealthComponent
├── HitboxComponent (Area2D)     # Gây sát thương khi chạm Hurtbox khác
└── VelocityComponent (Node)     # Tính acceleration, friction, knockback
```

**Lợi ích**: Hòm gỗ (`StaticBody2D`) muốn đập vỡ được? Chỉ cần gắn `HealthComponent` + `HurtboxComponent` vào là xong — không cần kế thừa từ `Enemy`!

---

## 2. Node-based Finite State Machine (FSM)

Khi nhân vật có trên 3 trạng thái (`Idle`, `Run`, `Jump`, `Fall`, `Dash`, `Attack`, `Hurt`), câu lệnh `if/elif` sẽ biến thành thảm họa. Hãy tách mỗi trạng thái thành một Node con dưới `StateMachine`:

```text
Player (CharacterBody2D)
└── StateMachine (Node)
    ├── IdleState (Node)
    ├── MoveState (Node)
    ├── JumpState (Node)
    └── DashState (Node)
```

Mỗi `State` chỉ có 4 hàm vòng đời chuẩn:
- `enter() -> void`
- `exit() -> void`
- `update(delta: float) -> void`
- `physics_update(delta: float) -> void`

Khi cần chuyển trạng thái, State phát signal `transitioned.emit(self, "DashState")` để `StateMachine` điều phối sạch sẽ.

---

## 3. Data-Driven Design với Custom `Resource` (`.tres`)

Đừng hardcode chỉ số quái vật hay vũ khí bằng `Dictionary` rời rạc trong code. Hãy tạo một `Resource` class:

```gdscript
class_name WeaponData
extends Resource

@export var display_name: String = ""
@export var damage: int = 10
@export var cooldown: float = 0.25
@export var projectile_scene: PackedScene
```

Sau đó bạn tạo các file `sword.tres`, `laser.tres`, `shotgun.tres` ngay trong Inspector. Một Scene `Weapon` duy nhất có thể dùng chung cho hàng chục loại vũ khí chỉ bằng cách đổi file `.tres`.

---

## 4. Signal Architecture: Direct Signals vs Event Bus

- **Direct Signals (Ưu tiên mặc định)**: Dùng giữa Cha–Con hoặc các node trong cùng một Scene. Dễ theo dõi luồng dữ liệu và dễ debug.
- **Event Bus (Autoload chỉ chứa Signal)**: Chỉ dùng cho các sự kiện **toàn cục thực sự** kết nối các hệ thống hoàn toàn tách biệt (ví dụ: `Enemy` chết sâu trong World → `AchievementManager` và `AudioManager` cùng lắng nghe).
  - **Cảnh báo**: Không biến Autoload thành "bãi rác biến toàn cục" (God Object). Một Autoload chỉ nên có 1 trách nhiệm duy nhất (Single Responsibility).

---

## 5. Scene Ownership & Decoupled Level Management

Đừng dùng `get_tree().change_scene_to_file()` một cách mù quáng cho game lớn nếu bạn cần giữ HUD, nhạc nền, màn hình loading hoặc chuyển cảnh mượt. Thay vào đó, dựng một Root Scene bền vững:

```text
GameRoot (Node)
├── WorldContainer (Node)     # Nơi load/unload các Level Scene
├── UILayer (CanvasLayer)     # HUD, Pause Menu, Fade Transition
└── AudioManager (Node)       # Nhạc nền phát liên tục không bị ngắt khi đổi màn
```

Kiến trúc này giúp chuyển màn mượt mà, dễ test từng Level độc lập bằng `F6`, và không bị mất state toàn cục.
