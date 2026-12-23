# Stage 00 — Setup & Godot Mental Model

> **Thời lượng dự kiến**: 2–3 ngày  
> **Mục tiêu**: Thiết lập môi trường Godot 4 chuẩn, nắm vững tư duy kiến trúc *Node & Scene* đặc trưng của Godot, và thành thạo **Typed GDScript** dựa trên nền tảng lập trình bạn đã có.

---

## Danh sách Bài học

1. [01 — Godot Mental Model](01-godot-mental-model.md)  
   *Scene Tree, Node, Composition over Inheritance, và hệ tọa độ 2D.*
2. [02 — Typed GDScript for Developers](02-typed-gdscript-for-devs.md)  
   *Crash course GDScript 4 cho người đã biết code (JS/Python/C#): static typing, `@export`, `@onready`, `Signal`, `Callable`, `await`.*
3. [03 — Project Setup & Git Workflow](03-project-setup-and-git.md)  
   *Cấu hình Project Settings chuẩn production (Strict Typing, Display/Stretch, Input Map) và dùng Git không xung đột với Godot.*

---

## Cài đặt nhanh trước khi bắt đầu

1. Tải **Godot 4.3+** (khuyến nghị **Godot 4.4+ Standard** — bản nhẹ ~60MB, giải nén chạy ngay, không cần .NET SDK) tại [godotengine.org](https://godotengine.org/download).
2. Khi mở Godot Editor lần đầu, hãy bật ngay 2 tuỳ chọn giúp code sạch hơn tại **Editor → Editor Settings**:
   - `Text Editor → Completion → Add Type Hints`: **On** (tự động sinh type hint khi autocomplete).
   - `Text Editor → Behavior → Navigation → Smooth Scrolling`: **On**.

---

## Mastery Check (Tiêu chí hoàn thành Stage 00)

Trước khi chuyển sang **Stage 01**, hãy chắc chắn bạn trả lời trôi chảy 4 câu hỏi sau:
1. Tại sao trong Godot, một `Scene` vừa giống một **Class/Component** vừa giống một **Prefab**?
2. Khác biệt cốt lõi giữa `_ready()` và `@onready` là gì?
3. Khi nào dùng `@export` thay vì hardcode hằng số trong script?
4. Tại sao nên bật `untyped_declaration` warning trong Project Settings ngay từ ngày đầu?
