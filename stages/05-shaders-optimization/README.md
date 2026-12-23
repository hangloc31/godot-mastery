# Stage 05 — Visual Polish, Shaders & Performance

> **Thời lượng dự kiến**: 2 tuần  
> **Tiền đề**: Đã nắm vững cả 2D và 3D trong Godot 4.  
> **Mini-Project mục tiêu**: *Shader Lab & High-Load Stress Test Benchmark*.

---

## Kiến thức Cốt lõi

1. **Godot Shading Language (GSL)**:
   - `shader_type canvas_item` (2D): Hit Flash, 2D Outline, Dissolve bằng Noise Texture, Scrolling Background, Screen-space Vignette/CRT.
   - `shader_type spatial` (3D): Stylized Water, Fresnel Rim Light, Wind Sway cho cây cỏ, Triplanar Mapping.
   - Tận dụng **Inline Shader Previews** (Godot 4.7+) để kiểm tra và debug từng bước tính toán shader ngay trong Editor.
2. **Profiling & Tối ưu Hiệu năng**:
   - Đọc **Godot Profiler**, **Visual Profiler** và **Monitors** (FPS, Draw Calls, Physics Time, Video RAM).
   - **Object Pooling** cho đạn / hiệu ứng số lượng lớn thay vì `instantiate()`/`queue_free()` liên tục.
   - Dùng `MultiMeshInstance2D` / `MultiMeshInstance3D` để render hàng nghìn vật thể trong 1 Draw Call.
   - Đa luồng với `WorkerThreadPool` cho tác vụ nặng (tạo bản đồ procedural, pathfinding lớn).
3. **Automated Testing trong Godot 4**:
   - Cài đặt và viết Unit / Integration Tests với **GUT** (Godot Unit Test) hoặc **GdUnit4** cho các hệ thống cốt lõi (Combat, Inventory, Save/Load).

---

## Mastery Check (Tiêu chí Hoàn thành)
- [ ] Tự viết được ít nhất 3 shader không copy-paste mù quáng (hiểu rõ `UV`, `TIME`, `TEXTURE`, `uniform`).
- [ ] Tối ưu được một scene stress-test từ <30 FPS lên ổn định 60 FPS và chứng minh bằng số liệu Profiler.
- [ ] Có bộ test tự động chạy xanh cho ít nhất 1 hệ thống logic game.
