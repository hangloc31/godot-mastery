# Stage 04 — Transition to 3D

> **Thời lượng dự kiến**: 2–3 tuần  
> **Tiền đề**: Đã thành thạo kiến trúc Godot 2D (Stage 01–03).  
> **Mini-Project mục tiêu**: *3D Exploration / Action Prototype*.

---

## Kiến thức Cốt lõi

1. **Không gian & Toán học 3D trong Godot**:
   - Hệ trục 3D (Right-handed: **+Y hướng lên**, **-Z là phía trước**!).
   - `Vector3`, `Transform3D`, `Basis`, `Quaternion` (và cách tránh Gimbal Lock khi xoay nhân vật/camera).
2. **3D Character Controller & Camera Rig**:
   - `CharacterBody3D` di chuyển tương đối theo hướng nhìn của Camera.
   - Third-Person Camera với `SpringArm3D` (tự động thu gần khi vướng tường) & `InputEventMouseMotion` (`Input.MOUSE_MODE_CAPTURED`).
3. **Greyboxing, Lighting & Environment**:
   - Dựng map thử nghiệm nhanh bằng **CSG Nodes** (`CSGBox3D`, `CSGCombiner3D`) và `GridMap`.
   - `DirectionalLight3D`, `AreaLight3D` (Godot 4.7+ cho ánh sáng phẳng mềm), `WorldEnvironment` (Procedural Sky, Fog, Glow/Bloom, SSAO, SDFGI/LightmapGI).
   - Hiệu ứng VFX 3D tích hợp sẵn với `Trail3D` (Godot 4.8) cho vệt kiếm, đạn hoặc phép thuật.
4. **3D Navigation & Animation**:
   - `NavigationRegion3D` + `NavigationAgent3D` cho Enemy tìm đường né chướng ngại vật.
   - Import model `.glb`/`.gltf` từ Blender, dựng `AnimationTree` với StateMachine & BlendSpace2D.

---

## Mastery Check (Tiêu chí Hoàn thành)
- [ ] Nhân vật 3D di chuyển, nhảy, xoay mượt theo hướng camera trên địa hình có dốc và bậc thang.
- [ ] Camera `SpringArm3D` không bao giờ xuyên qua tường.
- [ ] Enemy dùng `NavigationAgent3D` tự tìm đường đuổi theo Player vòng qua vật cản.
