# Game Design Document (1-Page GDD Template)

> Giữ bản GDD gọn trong 1–2 trang để bạn luôn tập trung vào giá trị cốt lõi của game.

## 1. Tổng quan (High Concept)
- **Tên dự án**: `[Tên game của bạn]`
- **Thể loại**: `[Ví dụ: 2D Top-Down Roguelite / Precision Platformer / 3D Puzzle]`
- **Elevator Pitch (1–2 câu)**: `[Mô tả ngắn gọn game này là gì và điểm thú vị nhất của nó]`
- **Nền tảng mục tiêu**: `[Windows / Web (Itch.io)]`
- **Thời lượng chơi dự kiến**: `[10–30 phút]`

## 2. Core Gameplay Loop
Mô tả vòng lặp chính người chơi lặp đi lặp lại mỗi 30 giây – 2 phút:
1. `[Hành động 1: Khám phá / Né đòn / Giải đố]`
2. `[Hành động 2: Thu thập / Đánh bại mục tiêu]`
3. `[Phần thưởng: Nâng cấp / Mở khóa khu vực mới]`

## 3. Ba Trụ cột Thiết kế (Design Pillars)
Chọn đúng 3 tính từ định hướng mọi quyết định thiết kế (nếu tính năng nào không phục vụ 3 trụ cột này → cắt bỏ!):
1. `[Trụ cột 1 — ví dụ: Nhanh & Quyết đoán]`
2. `[Trụ cột 2 — ví dụ: Rủi ro cao, phần thưởng lớn]`
3. `[Trụ cột 3 — ví dụ: Dễ học trong 10 giây, khó làm chủ]`

## 4. Kiến trúc Kỹ thuật Dự kiến (Godot 4)
- **Danh sách Scene cốt lõi**: `Main`, `Player`, `Enemy`, `Level`, `HUD`...
- **Custom Resources (`.tres`)**: `[WeaponData, LevelData...]`
- **Autoloads (tối thiểu)**: `[AudioManager, SaveManager]`

## 5. Phạm vi MVP vs Cut List
- **Bắt buộc có (Must-have cho v1.0)**:
  - [ ] Core mechanic hoàn chỉnh
  - [ ] 3 màn chơi / 1 boss hoặc endless mode có độ khó tăng dần
  - [ ] Main Menu, Pause Menu, Settings, Game Over / Victory
  - [ ] SFX + BGM cơ bản
- **Cắt bỏ để sau (Out of scope cho v1.0)**:
  - Multiplayer, cốt truyện dài, 20 loại vũ khí...
