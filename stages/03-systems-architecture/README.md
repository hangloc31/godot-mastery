# Stage 03 — Systems, Data & Architecture

> **Thời lượng dự kiến**: 2–3 tuần  
> **Tiền đề**: Đã hoàn thành Stage 02 (FSM & 2D Platformer).  
> **Mini-Project mục tiêu**: *Top-Down Action RPG Slice* (Combat, Inventory, Stats, Save/Load).

---

## Kiến thức Cốt lõi

1. **Data-Driven Design với Custom `Resource` (`.tres`)**:
   - Thiết kế `WeaponData`, `EnemyData`, `ItemData` kế thừa từ `Resource`.
   - Tạo nội dung game mới hoàn toàn bằng dữ liệu `.tres` mà không cần sửa code.
2. **Component Pattern (Composition thực chiến)**:
   - `HealthComponent`, `HitboxComponent`, `HurtboxComponent`, `VelocityComponent`, `KnockbackComponent`.
   - Tái sử dụng cùng một bộ component cho cả Player, Enemy và vật thể phá hủy được (thùng gỗ, bình gốm).
3. **Global Architecture & Scene Management**:
   - Khi nào nên dùng **Autoload** (AudioManager, SaveManager, EventBus) và khi nào **tuyệt đối tránh**.
   - Scene Manager có màn hình chuyển cảnh mượt (`FadeTransition` bằng `AnimationPlayer` / `Tween`).
4. **Save / Load & UI Architecture**:
   - So sánh `ConfigFile`, `JSON`, và `ResourceSaver` (kèm bảo mật dữ liệu save).
   - Responsive UI với `Theme`, `StyleBoxFlat`, `GridContainer`, hỗ trợ điều hướng bằng bàn phím & tay cầm (`focus_neighbor`).
   - Tận dụng **Control Offset Transforms** (Godot 4.7+) cho animation UI mượt mà và **Control Node Sound Effects** (Godot 4.8) để gắn âm thanh tương tác trực tiếp cho nút bấm.

---

## Mastery Check (Tiêu chí Hoàn thành)
- [ ] Thêm được 1 vũ khí mới và 1 loại quái mới chỉ bằng cách tạo file `.tres` trong Inspector.
- [ ] Lưu được tiến độ người chơi (vị trí, máu, vật phẩm), tắt game mở lại khôi phục chính xác.
- [ ] Toàn bộ UI menu điều khiển được 100% bằng bàn phím không cần chuột.
