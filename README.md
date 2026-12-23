# Godot Mastery — Từ Newbie đến Master (Godot 4 & Typed GDScript)

Monorepo học tập, thực hành và xây dựng hệ thống kiến thức làm game bài bản với **Godot 4** bằng **Typed GDScript** — đi từ nền tảng **2D vững chắc**, mở rộng lên **3D**, làm chủ **Shaders & Optimization**, cho đến **Export & Shipping** game thương mại của riêng bạn.

> **Dành cho ai?** Lập trình viên đã nắm lập trình cơ bản ở ngôn ngữ khác (JS/TS, Python, C#, Java...) nhưng mới bắt đầu với Godot & Game Development, muốn học theo tư duy kiến trúc sạch (production-ready) ngay từ dòng code đầu tiên.

---

## Triết lý Học tập của Repo

1. **Learn by Building**: Mọi giai đoạn đều gắn với một Mini-Project Godot 4 độc lập (`project.godot` riêng) có thể mở và chạy trực tiếp.
2. **Typed GDScript 100%**: Luôn khai báo kiểu tĩnh (static typing) và bật cảnh báo strict typing trong Godot Editor để bắt lỗi sớm và code sạch như sản phẩm thực tế.
3. **Composition over Inheritance**: Nắm vững kiến trúc đặc trưng của Godot — *Scene Tree*, *Component Pattern*, *Custom Resource* và nguyên tắc vàng **"Call Down, Signal Up"**.
4. **Zero-Friction Practice**: Các project mẫu dùng procedural geometry hoặc asset tích hợp sẵn để bạn bấm `F5` chạy ngay mà không phải đi săn tài nguyên bên ngoài trước khi hiểu cơ chế.

---

## Yêu cầu Cài đặt

1. Tải **Godot Engine 4.3+** (khuyến nghị bản ổn định mới nhất **Godot 4.4+ Standard**, không cần bản .NET) tại [godotengine.org](https://godotengine.org/download).
2. Clone hoặc mở repo này trên máy.
3. Để mở một Mini-Project: mở **Godot Project Manager** → bấm **Import** → chọn file `project.godot` trong thư mục dự án của giai đoạn tương ứng (ví dụ: `stages/01-2d-foundations/project/project.godot`) → bấm **F5** để chạy thử.

---

## Lộ trình Tổng quan (7 Giai đoạn + Capstone)

Xem bản đồ năng lực chi tiết tại [ROADMAP.md](ROADMAP.md) và theo dõi tiến độ hàng ngày tại [PROGRESS.md](PROGRESS.md).

| Giai đoạn | Chủ đề trọng tâm | Mini-Project | Trạng thái |
| :--- | :--- | :--- | :--- |
| **[Stage 00](stages/00-setup/README.md)** | Setup, Godot Mental Model, Typed GDScript & Git | Cấu hình môi trường & Editor chuẩn | Đầy đủ giáo trình |
| **[Stage 01](stages/01-2d-foundations/README.md)** | 2D Core Loop, Physics, Collisions, Signals, Spawning & HUD | **Neon Dodge** (2D Top-Down Survival) | Đầy đủ giáo trình + Project chạy ngay |
| **[Stage 02](stages/02-2d-platformer/README.md)** | TileMapLayer, Camera2D, Game Feel (Juice), Node-based FSM, Audio | Precision 2D Platformer | Blueprint sẵn sàng |
| **[Stage 03](stages/03-systems-architecture/README.md)** | Custom Resources, Component Pattern, Save/Load, Inventory & UI | Top-Down Action RPG Slice | Blueprint sẵn sàng |
| **[Stage 04](stages/04-3d-foundations/README.md)** | Transform3D, CharacterBody3D, SpringArm Camera, Lighting, NavMesh 3D | 3D Exploration / Action Prototype | Blueprint sẵn sàng |
| **[Stage 05](stages/05-shaders-optimization/README.md)** | 2D/3D Shaders, Profiler, Object Pooling, Multithreading, Automated Tests | Shader Lab & Stress Test Benchmark | Blueprint sẵn sàng |
| **[Stage 06](stages/06-production-shipping/README.md)** | Localization, Settings Menu, Export Templates, CI/CD & Publishing | Release Pipeline (Windows / Web / Itch.io) | Blueprint sẵn sàng |
| **[Capstone](capstone/README.md)** | Thiết kế & phát hành game gốc của riêng bạn | **Your Original Game** | GDD Template & Checklist |

---

## Thư viện Tra cứu Nhanh (`docs/`)

- [GDScript Style Guide](docs/gdscript-style-guide.md) — Quy ước viết Typed GDScript sạch chuẩn production.
- [Godot 4 Cheatsheet](docs/godot-cheatsheet.md) — Vòng đời Node, chọn Physics Node, Vector math, Collision Layers/Masks.
- [Architecture Patterns](docs/architecture-patterns.md) — Composition, Call-Down-Signal-Up, Custom Resources, FSM, Event Bus.

---

## Cách Học Hiệu quả với Repo này

1. Đọc kỹ giáo trình trong thư mục `stages/XX-.../` theo thứ tự đánh số (`01`, `02`, `03`...).
2. Mở Mini-Project của giai đoạn đó trong Godot 4, chạy thử (`F5`), đọc mã nguồn và cấu trúc Scene Tree.
3. Hoàn thành toàn bộ bài tập trong `exercises.md` (tự code trên nhánh Git riêng hoặc trực tiếp trong project).
4. Đối chiếu **Tiêu chí Hoàn thành (Definition of Mastery)** và đánh dấu tiến độ vào [PROGRESS.md](PROGRESS.md) trước khi sang giai đoạn mới.
