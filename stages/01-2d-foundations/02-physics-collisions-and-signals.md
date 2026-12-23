# 02 — Physics, Collisions & Signals

Sau khi nhân vật biết di chuyển, bước tiếp theo là để các đối tượng trong game **tương tác với nhau** mà không tạo ra mớ code ràng buộc chéo (spaghetti coupling).

---

## 1. `Area2D` vs `CharacterBody2D`

Trong *Neon Dodge*:
- **`Player`** là `CharacterBody2D`: cần di chuyển mượt và có thể trượt dọc theo tường nếu sau này bạn thêm chướng ngại vật.
- **`Hazard`** (vật thể nguy hiểm lao qua màn hình) là `Area2D`: chỉ cần bay theo hướng cố định và **phát hiện khi chạm vào Player** mà không cần tính toán phản lực va đập vật lý nặng nề.

---

## 2. Thiết lập Collision Layers & Masks (Kỹ năng bắt buộc)

Mở `Project → Project Settings → Layer Names → 2D Physics` trong project *Neon Dodge*, bạn sẽ thấy 3 lớp đã được đặt tên rõ ràng:
- Layer 1: `player`
- Layer 2: `hazard`
- Layer 3: `world`

Cấu hình chuẩn:
- **`Player`**: `collision_layer = 1` (`player`), `collision_mask = 4` (bit thứ 3 = `world`).
- **`Hazard`**: `collision_layer = 2` (`hazard`), `collision_mask = 1` (bit thứ 1 = `player`).

> **Tại sao tách như vậy?**  
> - Hai `Hazard` bay cắt ngang nhau sẽ **không kích hoạt tín hiệu va chạm vô ích** (vì Hazard chỉ lắng nghe mask `player`).
> - Khi `Hazard` chạm `Player`, chỉ có `Hazard` phát signal `body_entered(body: Node2D)` đúng 1 lần, rất dễ kiểm soát và tối ưu CPU.

---

## 3. Áp dụng Nguyên tắc "Call Down, Signal Up"

Hãy quan sát luồng tương tác khi Player bị trúng Hazard trong *Neon Dodge*:

```text
1. Hazard (Area2D) chạm Player (CharacterBody2D)
2. Hazard gọi: if body is Player: body.take_hit()
3. Player tắt điều khiển, ẩn đi, và phát signal: hit.emit()
4. Main (đã connect player.hit) nhận signal -> dừng SpawnTimer, báo HUD hiện Game Over
5. Người chơi bấm Restart trên HUD -> HUD phát signal: restart_requested.emit()
6. Main nhận restart_requested -> xóa hết Hazard cũ, gọi player.reset(), bật lại SpawnTimer
```

Hãy để ý điều kỳ diệu của thiết kế này:
- `Player` **không hề biết** `Main` hay `HUD` tồn tại.
- `HUD` **không hề biết** `Player` hay `Hazard` tồn tại.
- `Hazard` **không hề biết** `Main` hay `HUD` tồn tại.
- Chỉ duy nhất `Main` đóng vai trò nhạc trưởng (Orchestrator) nối các mảnh ghép lại với nhau!

---

## 4. Cảnh báo nhỏ khi tắt Collision trong lúc va chạm

Khi đang nằm bên trong callback `body_entered` (đang giữa bước tính toán Physics), Godot **không cho phép** thay đổi trực tiếp `collision_shape.disabled = true` vì Physics Server đang khóa trạng thái.

Cách xử lý chuẩn Godot 4 là dùng **`set_deferred()`** để dời lệnh đó sang cuối bước vật lý an toàn:

```gdscript
_collision_shape.set_deferred("disabled", true)
```

Ghi nhớ mẹo `set_deferred()` này — nó sẽ cứu bạn khỏi rất nhiều cảnh báo đỏ trong Output console!
