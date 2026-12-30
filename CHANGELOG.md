# Changelog

## 1.1.4-zh.1 — 2026-12-30

- 新建 Vodka Continued 覆盖层汉化仓库；首个版本针对上游 tag `vodka-continued-1.1.4`（提交 `0209b943fd2b`）：以原版 VODKA 0.9.2 汉化树为基底对 1.1.4 做三方合并，按新目录结构逐项重译，共 60 个文件 +2,236 / −1,887。
- Legacy 覆盖层：F10 由 7 分页增至 **8 分页**（新增「路径追踪」分页）、新增 F1 路径追踪菜单、共享 `larp-overlay::generation` 帧生成/超分状态与阻塞提示、新增 `anti_lag` / `shadow_smoothing` 等设置项与 `fields.rs` 按键定义、F9 性能面板与通知同步。
- Native 渲染器：`native/crates/hustler-pc/src/panels/*`（F9/F10/通知/等待/进度/设置）与 `native/crates/larp-game/src/settings.rs`（78 条设置标签/说明 + 8 条 Native 专属设置）汉化；`hustler_game.dll` 同步内嵌中文字体。Native 着色器准备阶段的 GDI 点阵进度条保留英文（点阵字库不支持中文）。
- 中文字体重新子集化：Noto Sans SC Medium（`wght=500`），1,023 字形，277,448 B；`text.rs` 支持 CJK 回退、断行与单位归一化。
- 构建：主程序使用官方构建标记 `0209b943fd2b-20261229171539`、Rust 1.98.1、`-C target-cpu=x86-64-v3`、fat LTO + codegen-units=1，并先获取 FidelityFX SDK v2.4.0 帧生成源码；Native workspace 同步编译。`shader-key` 校验通过。
- 产物：`vodka-continued.exe` 44,402,176 B，SHA-256 `24ff0933965516c389219f42283dc15a941e2b86e51ba340d034b6255987b333`；`native/hustler_game.dll` 12,497,920 B，SHA-256 `9b4daaa771ac05e99b07c152631afcbf658e1bb30a1ca8516df230f1020cf214`；打包 `vodka-continued-zh-1.1.4.zip` 21,226,345 B，SHA-256 `4b372da1bfdb8e30d454b6abeaf5dd542c57a522c4d0ab4c54cbacc81ed81779`。
- 预览：11 张中文样张（F10 画面 / 路径追踪 / 手柄 / 高级、F1 路径追踪、F9 完整 / 简洁 / Native 完整、通知-显存告警 / 着色器进度 / 限帧条）。