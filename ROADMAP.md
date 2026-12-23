# Lộ trình Godot Mastery (Newbie → Master)

Tài liệu này định nghĩa toàn bộ bản đồ năng lực, thứ tự học và **tiêu chí hoàn thành (Definition of Mastery)** cho từng giai đoạn để bạn không chỉ "xem tutorial làm theo" mà thực sự làm chủ Godot 4 và tự thiết kế kiến trúc game của riêng mình.

---

## Bản đồ Phụ thuộc Kiến thức

```mermaid
flowchart LR
    S0["Stage 00<br/>Mental Model &<br/>Typed GDScript"] --> S1["Stage 01<br/>2D Foundations &<br/>Core Loop"]
    S1 --> S2["Stage 02<br/>2D Platformer,<br/>Juice & FSM"]
    S2 --> S3["Stage 03<br/>Systems, Data &<br/>Architecture"]
    S3 --> S4["Stage 04<br/>Transition to 3D"]
    S3 --> S5["Stage 05<br/>Shaders, Perf &<br/>Testing"]
    S4 --> S5
    S5 --> S6["Stage 06<br/>Production &<br/>Shipping"]
    S6 --> Cap["Capstone<br/>Your Own Game"]
```

---

## Chi tiết Từng Giai đoạn

### Stage 00 — Setup & Godot Mental Model *(~2–3 ngày)*
- **Mục tiêu**: Hiểu sâu triết lý Scene/Node của Godot và viết thành thạo Typed GDScript theo đúng idiom của Godot 4.
- **Kiến thức cốt lõi**: Scene Tree, Composition vs Inheritance, Hệ tọa độ 2D, Typed GDScript (`@export`, `@onready`, `class_name`, `Signal`, `Callable`, `await`), Project Settings chuẩn, Git cho Godot.
- **Definition of Mastery**: Tự tạo được một project Godot 4 mới cấu hình chuẩn strict typing, giải thích rõ khi nào nên tách một nhóm Node thành Scene riêng.

### Stage 01 — 2D Foundations & Core Game Loop *(~1 tuần)*
- **Mục tiêu**: Hiểu vòng lặp game thực tế và hoàn thành game 2D playable đầu tiên từ đầu đến cuối.
- **Kiến thức cốt lõi**: `_process` vs `_physics_process`, `delta`, Input Map & `Input.get_vector()`, `CharacterBody2D`, `Area2D`, Collision Layers & Masks, Instancing `PackedScene`, `Timer`, `CanvasLayer` + `Control` HUD, *Call Down, Signal Up*.
- **Mini-Project**: **Neon Dodge** (2D Top-Down Arena Survival) + 5 bài tập nâng cấp (Dash, Difficulty Scaling, Collectibles, Screen Shake, High Score Persistence).
- **Definition of Mastery**: Tự tay build lại được một game arcade 2D có Player, Hazard/Enemy, Spawner, Score, Game Over, Restart mà không cần tra tutorial.

### Stage 02 — 2D Action Platformer & Game Feel *(~2 tuần)*
- **Mục tiêu**: Nâng từ "game chạy được" lên "game chơi sướng tay" (Game Feel / Juice) và quản lý logic nhân vật phức tạp không bị code spaghetti.
- **Kiến thức cốt lõi**: `TileMapLayer` (Godot 4.3+), `Camera2D` (smoothing, limits, screen shake), Coyote Time, Jump Buffering, Variable Jump Height, `Tween`, `GPUParticles2D`, `AudioStreamPlayer2D` & Audio Buses, **Node-based Finite State Machine (FSM)**.
- **Mini-Project**: Precision 2D Platformer (1–2 màn chơi hoàn chỉnh có checkpoint, bẫy, enemy tuần tra).
- **Definition of Mastery**: Tách được mọi trạng thái nhân vật (Idle, Run, Jump, Fall, Dash, Hurt) thành các State Node độc lập; thêm trạng thái mới (ví dụ Wall Slide) không làm vỡ code cũ.

### Stage 03 — Systems, Data & Architecture *(~2–3 tuần)*
- **Mục tiêu**: Xây dựng kiến trúc sạch cho game có quy mô vừa và lớn (nhiều loại vật phẩm, kẻ địch, màn chơi, lưu tiến độ).
- **Kiến thức cốt lõi**: Custom `Resource` (`.tres`) cho Data-Driven Design, Component Pattern (`HealthComponent`, `HitboxComponent`, `HurtboxComponent`), Scene Manager & Transitions, Event Bus vs Direct Signals, Save/Load (`ConfigFile` / JSON / `ResourceSaver`), Responsive UI & Keyboard/Gamepad Focus.
- **Mini-Project**: Top-Down Action RPG Slice (Combat, Inventory đơn giản, Dialog/Stats từ `.tres`, Save & Load).
- **Definition of Mastery**: Tạo thêm 1 loại vũ khí hoặc 1 loại quái mới chỉ bằng cách tạo file `.tres` trong Inspector mà không cần sửa code logic cốt lõi.

### Stage 04 — Transition to 3D *(~2–3 tuần)*
- **Mục tiêu**: Chuyển hóa toàn bộ tư duy 2D sang không gian 3D mà không bị choáng ngợp bởi toán học 3D.
- **Kiến thức cốt lõi**: Không gian 3D (`Vector3`, `Transform3D`, `Basis`, tránh Gimbal Lock), `CharacterBody3D`, Third-Person & First-Person Camera Rig (`SpringArm3D`), Lighting (`DirectionalLight3D`, `WorldEnvironment`, Shadows), CSG Prototyping & `GridMap`, `NavigationRegion3D` AI pathfinding, Import `.glb/.gltf` & `AnimationTree`.
- **Mini-Project**: 3D Exploration / Action Prototype (nhân vật 3D di chuyển, xoay mượt theo hướng camera, tương tác vật thể, enemy biết tìm đường né vật cản).
- **Definition of Mastery**: Tự dựng được một 3D Controller hoàn chỉnh có camera không xuyên tường và tích hợp animation blend mượt mà.

### Stage 05 — Visual Polish, Shaders & Performance *(~2 tuần)*
- **Mục tiêu**: Làm chủ đồ họa tùy biến và năng lực chẩn đoán, tối ưu hiệu năng ở cấp độ Senior/Master.
- **Kiến thức cốt lõi**: Godot Shading Language (`CanvasItem` 2D & `Spatial` 3D: Hit Flash, Outline, Dissolve, Water, Post-Processing), Godot Profiler & Monitors, Draw Calls & Batching, Object Pooling, `WorkerThreadPool` (Multithreading), Automated Testing với **GUT** hoặc **GdUnit4**.
- **Mini-Project**: Shader Lab + Stress Test Benchmark (tối ưu từ 500 lên 5,000+ thực thể giữ vững 60 FPS).
- **Definition of Mastery**: Đọc được Profiler để chỉ ra chính xác bottleneck (CPU script vs Physics vs GPU fillrate) và viết được unit/integration test cho hệ thống combat/save.

### Stage 06 — Production, Export & Shipping *(~1–2 tuần)*
- **Mục tiêu**: Biến project trong editor thành sản phẩm thực sự sẵn sàng đến tay người chơi.
- **Kiến thức cốt lõi**: Localization (CSV/PO), Settings Menu hoàn chỉnh (Display, Audio Buses, Keybind Remapping), Export Templates (Windows, Linux, Web/HTML5), tự động hóa build bằng GitHub Actions & Butler (Itch.io), quản lý scope và kiểm thử release.
- **Mini-Project**: Đóng gói & phát hành một bản build chơi được trên Web (Itch.io) và Windows.
- **Definition of Mastery**: Bấm 1 nút (hoặc push tag Git) tự động xuất bản build sạch, chạy ổn định trên máy khác không cài Godot.

### Capstone — Your Original Game *(4–8 tuần)*
- **Mục tiêu**: Tự thiết kế GDD (1–2 trang), dựng kiến trúc, phát triển theo vertical slice và phát hành game gốc đầu tay của chính bạn.
- **Khuyến nghị**: Giữ scope nhỏ (1 core loop thật hay, thời lượng chơi 10–30 phút) để **chắc chắn hoàn thành và ship được**.
