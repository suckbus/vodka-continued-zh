# Vodka Continued 1.1.4 覆盖层汉化说明（F9 / F10 / F1 / 通知 / Native 面板）

适用版本：**Vodka Continued 1.1.4**（tag `vodka-continued-1.1.4`，提交 `0209b943fd2b52faa66b208bb5c160a4d9d41fc4`，2026-12-29 发布）。

Vodka Continued 是 VODKA 的分支启动器：界面主体与旧版 VODKA 同源，但 1.1.4 已分叉（新增 Native 渲染器默认启用、Multiplayer 页、路径追踪等）。原版 VODKA `v0.9.2` 的汉化补丁与预编译 `vodka.exe` **不能**直接用于 1.1.4：除了文件版本不同，1.1.4 把帧生成设置抽到共享 crate `larp-overlay::generation`，把按键定义拆到 `fields.rs`，设置项目录改为按 key 多行定义，并新增 Native 渲染器专属面板与设置。本版汉化以原版 `v0.9.2` 汉化树为基底、对上游 `vodka-continued-1.1.4` 做三方合并并逐项补译。

## 哈希对照

| 对象 | 大小 | SHA-256 |
|---|---|---|
| 官方 `vodka-continued-win64.zip`（官方原包） | 39,148,343 字节 | `53bab274f4f54d1a3e7fbef260e9fb7196be7a64b2b1ca7b32d7426ed1c6f892`（与官方 SHA256SUMS 一致） |
| ├ 官方 `vodka-continued.exe`（包内原版） | 44,947,968 字节 | `59fa0bfb3f60358a9092093cff8f998de7a8219fa8295036833a3883dd54cbbd` |
| ├ 官方 `native\hustler_game.dll`（Native 渲染器原版） | 12,205,568 字节 | `a10e36f01b9f8d08cc9fb18993264f961d0d6e384878b48398758a2678d1c408` |
| **汉化版 `vodka-continued.exe`**（Release 附件） | 44,402,176 字节 | `24ff0933965516c389219f42283dc15a941e2b86e51ba340d034b6255987b333` |
| **汉化版 `native\hustler_game.dll`**（Release 附件） | 12,497,920 字节 | `9b4daaa771ac05e99b07c152631afcbf658e1bb30a1ca8516df230f1020cf214` |
| 打包 `vodka-continued-zh-1.1.4.zip`（含以上两个文件，保持 `native/` 目录） | 21,226,345 字节 | `4b372da1bfdb8e30d454b6abeaf5dd542c57a522c4d0ab4c54cbacc81ed81779` |

> 汉化版由上游 tag `vodka-continued-1.1.4`（`0209b943fd2b`）源码自编译：
> - 主程序：`cargo build --release --locked -p larp --target x86_64-pc-windows-msvc`，仓库锁定 Rust 1.98.1，`RUSTFLAGS="-C target-cpu=x86-64-v3"`，`VODKA_BUILD_ID="0209b943fd2b-20261229171539"`，`Cargo.toml` 的 release profile 为 fat LTO + codegen-units=1；已先运行 `scripts/fetch-ffx.ps1` 取 FidelityFX SDK v2.4.0 帧生成源码（日志无 “FSR 3.1 frame generation fixes left out” 警告）。
> - Native 渲染器：在 `native` workspace 执行 `cargo build --release --locked --target x86_64-pc-windows-msvc -p hustler-game -p hustler-shadermaker -p hustler-packtool -p vodka-native`（同一汉化源码，Rust 1.98.1），只把包含界面文案与中文字体的 `hustler_game.dll` 放进附件；`vodka-native.exe` / `hustler.exe` / `packtool.exe` 字节数与官方一致、不含界面中文，`shadermaker.exe` 仅构建环境差异，三者沿用官方原文件。
> - 未使用官方 PGO，`vodka-continued.exe` 比官方小约 0.52 MiB（545,792 字节）；功能与上游 1.1.4 一致。
> - 内嵌官方构建标记 `0209b943fd2b-20261229171539`（与官方 exe 一致），`vodka-continued.exe shader-key` 校验通过（`key manifest 14772a471806fe9d profiles nvidia,amd,amd-rdna2,amd-rdna4,amd-wine programs 25904`），启动日志打印 `build="VODKA-BUILD-ID:0209b943fd2b-20261229171539;"`。

## 替换 / 回滚

1. 先用官方 `vodka-continued-win64.zip`（或安装器）完整安装 **1.1.4**，保留原有 `settings.ini` / `bindings.ini` 与缓存。
2. 备份目录下的 `vodka-continued.exe` → `vodka-continued.exe.orig`，以及 `native\hustler_game.dll` → `native\hustler_game.dll.orig`。
3. 用 Release 附件 **`vodka-continued-zh-1.1.4.zip`** 直接解压到安装根目录覆盖（或手动把附件 `vodka-continued.exe` 与 `native\hustler_game.dll` 放到对应位置）。其余文件（启动器、`shader-replace\`、缓存、配置）都不需要动。
   - **两个文件都要替换**：1.1.4 的新装默认使用 Native 渲染器，Native 的 F9 / F10 / 通知面板由 `native\hustler_game.dll` 渲染；只换 exe 时 Native 模式仍是英文，只换 DLL 则旧 exe 仍显示英文。Legacy 模式与启动器入口由 `vodka-continued.exe` 负责。
4. 回滚：把两个 `.orig` 改回原名（或用官方 1.1.4 zip 重新解压）。

> 官方启动器自带简体中文，本汉化只覆盖游戏内 F9 性能面板、F10 设置菜单、F1 路径追踪菜单、顶部通知/限帧条/着色器进度，以及 Native 渲染器的对应面板。请注意本分支与原版 VODKA 的本地配置/参数可能冲突，建议在独立的 1.1.4 安装目录中测试，不要与原版 0.9.x 混放。

## 本次汉化范围

共 60 个文件（58 个源码文件修改 + 新增字体 `NotoSansSC.ttf` + 新增中文预览示例 `examples/zh_preview.rs`），+2,236 / −1,887 行：

1. **Legacy 覆盖层（`crates/larp-overlay`、`crates/larp-hle`）**
   - F10 设置菜单 8 个分页：画面、显示、操控、按键绑定、手柄、DualSense、高级、**路径追踪**（1.1.4 新增分页）；按 1.1.4 新的 `catalog.rs` 行定义逐项替换 118 条设置项标签/说明并补译新增 `anti_lag`、`shadow_smoothing` 等项；`fields.rs`、`controls.rs`、`tracing_tab.rs` 与 `menu/pathtracing.rs` 同步汉化。
   - `larp-overlay::generation`（1.1.4 从旧 `framegen.rs` 抽出的共享模块）：帧生成/超分/Reflex/光追等状态行与建议、阻塞提示、重启提示全部汉化。
   - F1 路径追踪菜单 `pathtracing.rs`：档位/画质/预设/接管设置/快捷键说明/左右对比/状态提示。
   - F9 性能面板 `perf/*`：标签、显存池名（流式/纹理/几何/光线追踪/拷贝/其他）、帧生成、Reflex 帧扭曲、限帧建议、管线状态等；性能面板三态与 Native 样式布局同步。
   - 顶部通知 `notice.rs`、显存告警与建议 `larp-gpu/src/overlay/advisor.rs`、设置持久化显示层 `larp-game/src/settings.rs`、`larp-hle/src/settings.rs`、`file.rs`、`change.rs`、`view.rs` 等（`settings.ini` / `bindings.ini` 键值仍保持英文）。
2. **Native 渲染器（`native/crates/hustler-pc/src/panels/*`、`native/crates/larp-game/src/settings.rs`）**
   - `panels/{advisor,controller,controls,menu,menu/view,mod,progress,waiting}.rs` 的 F9/F10/通知/等待/进度/设置面板文案批量汉化。
   - `native/crates/larp-game/src/settings.rs` 78 条设置的 `label` / `about` 复用共享设置与目录译文；8 条 Native 专属设置手工翻译：曝光（EV）、垂直同步、菜单不透明度、性能面板不透明度、性能面板位置（旧）、光线重建预设、纹理 Mip 偏移、显存预算（MiB）。
3. **中文字体与排版**
   - `crates/larp-overlay/assets/NotoSansSC.ttf`：Noto Sans SC 静态实例（`wght=500`），请求 1,094 字、覆盖 1,023 字形，277,448 字节，SIL OFL 1.1；缺失 71 个均为非界面字符（波兰/土耳其/阿拉伯/韩语测试字符与预览示例注释用字）。
   - `crates/larp-overlay/src/text.rs`：Outfit 可变字体 + 嵌入式 Noto Sans SC 回退，`Pen` / `wrap` / `Key` / `Mask` 支持 CJK 字宽与断行，单位做 `in_em` 归一化；保留原英文测试并新增 `cjk_falls_back_to_the_embedded_noto_font`（通过）。
4. **未汉化项**
   - `tracing` 日志、`println!` 控制台输出、错误上报与命令行文本；`settings.ini` / `bindings.ini` 键值。
   - **Native 着色器准备进度条**：`native/crates/larp-gpu/src/overlay.rs` + `pipeline/make.rs` 的 GDI 点阵字符网格 `progress_panel` 仅支持 ASCII，保留英文（只在着色器准备工作短暂显示，不影响 F9/F10）。
   - 品牌与商品名保留英文：DLSS、FSR、XeSS、NVIDIA Reflex、AMD Anti-Lag 2、DualSense、DualSense Edge、Xbox，以及 `Page Up` 等键名标识；启动器界面本身已自带简体中文。

## 预览

`preview/` 内为 1.1.4 汉化源码实际渲染函数生成的 11 张样张（使用 `crates/larp-overlay/examples/zh_preview.rs` 中文示例数据，8 分页布局）：

| | |
|---|---|
| ![F10 画面](preview/F10-画面.png) | ![F10 路径追踪](preview/F10-路径追踪.png) |
| ![F1 路径追踪](preview/F1-路径追踪.png) | ![F10 手柄](preview/F10-手柄.png) |
| ![F10 高级](preview/F10-高级.png) | ![F9 完整面板](preview/F9-完整面板.png) |
| ![F9 Native 完整面板](preview/F9-Native完整面板.png) | ![通知 显存告警](preview/通知-显存告警.png) |

其余样张：`F9-简洁面板.png`、`通知-着色器进度.png`、`通知-限帧条.png`。样张中 `Vodka Continued 1.1.4` 脚注取自 `SettingsView.version` 与 `draw_native`，与真实 exe 一致。

## 已知事项

- 源码内原有断言英文文案的单元测试未逐条改写（沿用 v0.9.x 汉化做法）：`cargo test -p larp-overlay --lib` 为 56 通过 / 16 失败，失败项均为断言英文 UI 文案或布局标签的旧期望（如 `"97% busy"`、`"Windows budget"`），不是渲染或功能错误；新增中文回退测试通过。release 构建、`shader-key` 清单校验与 11 张样张渲染均通过。
- 本机没有 Vodka Continued 实例，未进行真实游戏内热键/启动器配对实机验证；`VODKA_BUILD_ID` 字符串与官方 exe 一致。
- 上游仓库地址不在此列出；从源码构建需自备对应 tag `vodka-continued-1.1.4` 的源码目录。

## 复现 / 后续维护

- 补丁：`v1.1.4/vodka-continued-zh-1.1.4.patch`（60 个文件，+2,236 / −1,887，793,432 字节，含 `NotoSansSC.ttf` 与 `zh_preview.rs`；已在全新克隆的 `vodka-continued-1.1.4` 基线上验证 `git apply --check` 通过）。
- 一键构建（在仓库根目录执行，需自备 1.1.4 源码目录；`build.sh` 已默认写入官方 `VODKA_BUILD_ID` 并在首次构建时调用 `scripts/fetch-ffx.ps1`，同时编译 Native DLL）：

  ```bash
  bash build.sh 1.1.4 /path/to/vodka-continued-1.1.4
  ```

- 手动构建：

  ```bash
  cd vodka-continued-1.1.4
  git apply --binary ../v1.1.4/vodka-continued-zh-1.1.4.patch
  powershell -ExecutionPolicy Bypass -File scripts/fetch-ffx.ps1
  RUSTFLAGS="-C target-cpu=x86-64-v3" VODKA_BUILD_ID="0209b943fd2b-20261229171539" \
    cargo build --release --locked -p larp --target x86_64-pc-windows-msvc
  cd native
  RUSTFLAGS="-Clink-arg=/PDBALTPATH:%_PDB%" \
    cargo build --release --locked --target x86_64-pc-windows-msvc \
      -p hustler-game -p hustler-shadermaker -p hustler-packtool -p vodka-native
  ```

  产物：`target/x86_64-pc-windows-msvc/release/vodka.exe`（改名为 `vodka-continued.exe`）与 `native/target/x86_64-pc-windows-msvc/release/hustler_game.dll`（放到 `native\hustler_game.dll`）。

- 中文样张：`cargo run -p larp-overlay --example zh_preview -- ember 1.5 <输出目录>`（或先编译示例再直接运行生成的 exe，避免 `cargo run` 在部分安全软件下触发 `os error 5`）；再用图片工具无损重压缩 PNG。
- 改文案后补字：`python tools/mk_cjk_font.py <源码目录> "NotoSansSC[wght].ttf"`（已扩展为扫描 `native/crates/**/*.rs` 与 examples 下全部 `.rs`，覆盖 Native 面板用字）。