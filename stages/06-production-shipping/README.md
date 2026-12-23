# Stage 06 — Production, Export & Shipping

> **Thời lượng dự kiến**: 1–2 tuần  
> **Mục tiêu**: Biến dự án chạy trong Godot Editor thành sản phẩm hoàn chỉnh sẵn sàng phát hành đến tay người chơi thật.

---

## Kiến thức Cốt lõi

1. **Settings Menu & Accessibility**:
   - Đổi độ phân giải, Fullscreen/Windowed, VSync, lưu cấu hình vào `user://settings.cfg`.
   - Thanh trượt âm lượng theo đơn vị decibel (`linear_to_db()` / `db_to_linear()`) cho `Master`, `Music`, `SFX`.
   - **Keybind Remapping**: cho phép người chơi tự đổi phím trong `InputMap` và lưu lại.
2. **Localization (Đa ngôn ngữ)**:
   - Quản lý bản dịch bằng file `.csv` / `.po`, dùng `tr("KEY")` và chuyển đổi ngôn ngữ (Tiếng Việt / Tiếng Anh) ngay trong lúc chạy game.
3. **Export Templates & Multi-Platform Builds**:
   - Cài đặt Export Templates cho Windows (`.exe`), Linux, và Web/HTML5 (lưu ý giới hạn `SharedArrayBuffer` / Single-threaded Web export trên Itch.io).
   - Thiết lập Icon, Splash Screen, Version Number.
4. **CI/CD Tự động hóa Phát hành**:
   - Viết GitHub Actions workflow tự động export build khi push tag (`v1.0.0`) và đẩy thẳng lên **Itch.io** bằng `butler`.

---

## Mastery Check (Tiêu chí Hoàn thành)
- [ ] Game có Settings Menu hoạt động đầy đủ (âm thanh, màn hình, đổi phím) và nhớ thiết lập sau khi khởi động lại.
- [ ] Xuất bản thành công ít nhất 2 nền tảng (Windows + Web/HTML5) chạy mượt trên máy không cài Godot.
