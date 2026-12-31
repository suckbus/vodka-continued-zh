# Vodka Continued 1.1.5 覆盖层汉化说明（F9 / F10 / F1 / 通知 / Native 面板）

适用版本：**Vodka Continued 1.1.5**（tag `vodka-continued-1.1.5`，提交 `c978c8851fe659db5a63454476f54d959ac47920`，2026-12-30 发布）。

1.1.5 是 1.1.4 的修复版：主要修复 Native 渲染器在着色器准备后的崩溃、原生反射 / 光线重建 / 帧扭曲的显存增长、显卡停止响应时的诊断报告，以及 Legacy 后台着色器加载的内存占用。**覆盖层界面与设置项没有新增或改动**，1.1.4 汉化补丁可直接干净应用到 1.1.5 源码树（`git apply --check` 通过，0 冲突）；仅更新了预览示例里的版本号并重新编译验证。

## 1.1.4 → 1.1.5 上游差异核查

- 上游变更：31 个文件 +2,717 / −403，集中在 `native/crates/hustler-pc/src/render/*`（`crash.rs`、`dlss.rs`、`files_card.rs`、`framewarp.rs`、`hooks.rs`、`present.rs`、`rr/raw*`、`space.rs`、`stale.rs`、`tokens.rs`、`twins.rs` 等）、`crates/larp-gpu/src/pipeline/make/later.rs`、两份 `pipeline/manifest.rs`（新增运行时环境变量 `LARP_PC_RENDER_EVERY_SECS`）及版本号文件。
- 与本汉化补丁涉及的 58 个源码文件 **无重叠**，`larp-overlay` / `larp-hle` / `hustler-pc/src/panels/*` / `native/crates/larp-game/src/settings.rs` 的界面文案未变化。
- 新增英文字符串均为日志 / 崩溃报告 / 测试断言（如 `DXGI_ERROR_DEVICE_*`、`DRED page fault VA`、`system uptime` 等），写入日志或崩溃记录文件，不进入 F9 / F10 / F1 / 通知界面，按既有规则不汉化。
- 补丁相对 1.1.4 仅 `crates/larp-overlay/examples/zh_preview.rs` 中 3 处示例版本号由 `1.1.4` 改为 `1.1.5`，文件数与行数统计不变（60 文件，+2,236 / −1,887）。

## 哈希对照

| 对象 | 大小 | SHA-256 |
|---|---|---|
| 官方 `vodka-continued-win64.zip`（官方原包） | 39,556,599 字节 | `4326affaeb2796c209f64518490b2c024860bda5dbb43def6421dcdac7e570be`（与官方 SHA256SUMS 一致） |
| ├ 官方 `vodka-continued.exe`（包内原版） | 45,882,880 字节 | `70414a14a0ca3fe88d0a6420f4a66acbef43332f0f5714fa4583eb1ff790c9ed` |
| ├ 官方 `native\hustler_game.dll`（Native 渲染器原版） | 12,286,976 字节 | `a5c9a5d6da0ead4b92d70322bee0d1a4b3fcc80017f3abb8e4d6309771febd2` |
| **汉化版 `vodka-continued.exe`**（Release 附件） | 44,402,688 字节 | `9dd7776a6b37a6d36ae4bcc17cb3b52b2077f907ec88e8aaf922e33d289d9299` |
| **汉化版 `native\hustler_game.dll`**（Release 附件） | 12,578,816 字节 | `36d535664a350b9dc23cf04706adf1978042bc240d3d40ccf4e65085976215e7` |
| 打包 `vodka-continued-zh-1.1.5.zip`（含以上两个文件，保持 `native/` 目录） | 21,253,059 字节 | `6b0c2c10fd50c49e7bd3dcc6544a63b1f1cf76ba38ed03009bd59ae59d407aa6` |

> 汉化版由上游 tag `vodka-continued-1.1.5`（`c978c8851fe6`）源码自编译：
> - 主程序：`cargo build --release --locked -p larp --target x86_64-pc-windows-msvc`，仓库锁定 Rust 1.98.1，`RUSTFLAGS="-C target-cpu=x86-64-v3"`，`VODKA_BUILD_ID="c978c8851fe6-20261230161736"`，`Cargo.toml` release profile 为 fat LTO + codegen-units=1；FidelityFX SDK v2.4.0 的 13 个帧生成源码文件已按 `crates/larp-gpu/build.rs` 校验 SHA-256 后放入 `target/ffx-fg-v2.4.0/stock`，构建日志无 “FSR 3.1 frame generation fixes left out” 警告。
> - Native 渲染器：在 `native` workspace 执行 `cargo build --release --locked --target x86_64-pc-windows-msvc -p hustler-game -p hustler-shadermaker -p hustler-packtool -p vodka-native`（同一汉化源码，Rust 1.98.1），只把包含界面文案与中文字体的 `hustler_game.dll` 放进附件；`vodka-native.exe` / `hustler.exe` / `packtool.exe` 字节数与官方一致、不含界面中文，`shadermaker.exe` 仅构建环境差异，三者沿用官方原文件。
> - 未使用官方 PGO，`vodka-continued.exe` 比官方小 1,480,192 字节（约 1.41 MiB）；功能与上游 1.1.5 一致。
> - 内嵌官方构建标记 `c978c8851fe6-20261230161736`（与官方 exe 一致），`vodka-continued.exe shader-key` 校验通过（`key manifest 14772a471806fe9d profiles nvidia,amd,amd-rdna2,amd-rdna4,amd-wine programs 25904`），启动日志打印 `build="VODKA-BUILD-ID:c978c8851fe6-20261230161736;"`。

## 替换 / 回滚

1. 先用官方 `vodka-continued-win64.zip`（或安装器 / 启动器内置更新）完整安装 **1.1.5**，保留原有 `settings.ini` / `bindings.ini` 与缓存。
2. 备份目录下的 `vodka-continued.exe` → `vodka-continued.exe.orig`，以及 `native\hustler_game.dll` → `native\hustler_game.dll.orig`。
3. 用 Release 附件 **`vodka-continued-zh-1.1.5.zip`** 直接解压到安装根目录覆盖（或手动把附件 `vodka-continued.exe` 与 `native\hustler_game.dll` 放到对应位置）。其余文件（启动器、`shader-replace\`、缓存、配置）都不需要动。
   - **两个文件都要替换**：1.1.5 新装默认使用 Native 渲染器，Native 的 F9 / F10 / 通知面板由 `native\hustler_game.dll` 渲染；只换 exe 时 Native 模式仍是英文，只换 DLL 则旧 exe 仍显示英文。Legacy 模式与启动器入口由 `vodka-continued.exe` 负责。
4. 回滚：把两个 `.orig` 改回原名（或用官方 1.1.5 zip 重新解压）。

> 官方启动器自带简体中文，本汉化只覆盖游戏内 F9 性能面板、F10 设置菜单、F1 路径追踪菜单、顶部通知/限帧条/着色器进度，以及 Native 渲染器的对应面板。请注意本分支与原版 VODKA 的本地配置/参数可能冲突，建议在独立的 1.1.5 安装目录中测试，不要与原版 0.9.x 混放。

## 汉化范围（相对 1.1.4 汉化无文案增删）

共 60 个文件（58 个源码文件修改 + 新增字体 `NotoSansSC.ttf` + 新增中文预览示例 `examples/zh_preview.rs`），+2,236 / −1,887 行：

1. **Legacy 覆盖层（`crates/larp-overlay`、`crates/larp-hle`）**：F10 全部 8 个分页（画面、显示、操控、按键绑定、手柄、DualSense、高级、路径追踪）、F1 路径追踪菜单、共享 `larp-overlay::generation` 状态行与阻塞提示、F9 性能面板、顶部通知/限帧条/着色器进度、设置显示层（`settings.ini` / `bindings.ini` 键值保持英文）。
2. **Native 渲染器（`native/crates/hustler-pc/src/panels/*`、`native/crates/larp-game/src/settings.rs`）**：F9/F10/通知/等待/进度/设置面板文案，以及 78 条设置标签/说明与 8 条 Native 专属设置（曝光（EV）、垂直同步、菜单不透明度、性能面板不透明度、性能面板位置（旧）、光线重建预设、纹理 Mip 偏移、显存预算（MiB））。
3. **中文字体与排版**：`crates/larp-overlay/assets/NotoSansSC.ttf`，Noto Sans SC 静态实例（`wght=500`），1,023 字形，277,448 字节，SIL OFL 1.1；`text.rs` 支持 CJK 回退、断行与单位归一化。
4. **未汉化项**：
   - Native 着色器准备阶段的 GDI 点阵进度条（`native/crates/larp-gpu/src/overlay.rs` + `pipeline/make.rs` 的 `progress_panel`，点阵字库不支持中文，保留英文；只在准备阶段短暂显示，不影响 F9/F10）。
   - 1.1.5 新增的日志 / 崩溃报告 / DRED 诊断文本（如 `DXGI_ERROR_DEVICE_*`、`DRED page fault VA`）及 `tracing`、`println!` 输出；`settings.ini` / `bindings.ini` 键值。
   - 品牌与商品名保留英文：DLSS、FSR、XeSS、NVIDIA Reflex、AMD Anti-Lag 2、DualSense、DualSense Edge、Xbox，以及 `Page Up` 等键名标识；启动器界面本身已自带简体中文。

## 预览

`preview/` 内为 1.1.5 汉化源码实际渲染函数生成的 11 张样张（使用 `crates/larp-overlay/examples/zh_preview.rs` 中文示例数据，8 分页布局，脚注显示 `Vodka Continued 1.1.5`）：

| | |
|---|---|
| ![F10 画面](preview/F10-画面.png) | ![F10 路径追踪](preview/F10-路径追踪.png) |
| ![F1 路径追踪](preview/F1-路径追踪.png) | ![F10 手柄](preview/F10-手柄.png) |
| ![F10 高级](preview/F10-高级.png) | ![F9 完整面板](preview/F9-完整面板.png) |
| ![F9 Native 完整面板](preview/F9-Native完整面板.png) | ![通知 显存告警](preview/通知-显存告警.png) |

其余样张：`F9-简洁面板.png`、`通知-着色器进度.png`、`通知-限帧条.png`。

## 已知事项

- 源码内原有断言英文文案的单元测试未逐条改写（沿用 1.1.4 及原版仓库做法）；本次完成了 1.1.5 release 构建、`shader-key` 清单校验、官方构建标记核对与 11 张样张渲染验证。
- 本机没有 Vodka Continued 实例，未进行真实游戏内热键/启动器配对实机验证；`VODKA_BUILD_ID` 字符串与官方 1.1.5 exe 一致。
- 上游仓库地址不在此列出；从源码构建需自备对应 tag `vodka-continued-1.1.5` 的源码目录。

## 复现 / 后续维护

- 补丁：`v1.1.5/vodka-continued-zh-1.1.5.patch`（60 个文件，+2,236 / −1,887，793,432 字节，含 `NotoSansSC.ttf` 与 `zh_preview.rs`；已在全新克隆的 `vodka-continued-1.1.5` 基线上验证 `git apply --check` 通过）。
- 一键构建（在仓库根目录执行，需自备 1.1.5 源码目录；`build.sh` 已默认写入官方 `VODKA_BUILD_ID`，首次构建时调用 `scripts/fetch-ffx.ps1`，同时编译 Native DLL）：

  ```bash
  bash build.sh 1.1.5 /path/to/vodka-continued-1.1.5
  ```

- 手动构建：

  ```bash
  cd vodka-continued-1.1.5
  git apply --binary ../v1.1.5/vodka-continued-zh-1.1.5.patch
  powershell -ExecutionPolicy Bypass -File scripts/fetch-ffx.ps1
  RUSTFLAGS="-C target-cpu=x86-64-v3" VODKA_BUILD_ID="c978c8851fe6-20261230161736" \
    cargo build --release --locked -p larp --target x86_64-pc-windows-msvc
  cd native
  RUSTFLAGS="-Clink-arg=/PDBALTPATH:%_PDB%" \
    cargo build --release --locked --target x86_64-pc-windows-msvc \
      -p hustler-game -p hustler-shadermaker -p hustler-packtool -p vodka-native
  ```

  产物：`target/x86_64-pc-windows-msvc/release/vodka.exe`（改名为 `vodka-continued.exe`）与 `native/target/x86_64-pc-windows-msvc/release/hustler_game.dll`（放到 `native\hustler_game.dll`）。

- 中文样张：`cargo run -p larp-overlay --example zh_preview -- ember 1.5 <输出目录>`（或先编译示例再直接运行生成的 exe，避免 `cargo run` 在部分安全软件下触发 `os error 5`）；再用图片工具无损重压缩 PNG。
- 改文案后补字：`python tools/mk_cjk_font.py <源码目录> "NotoSansSC[wght].ttf"`（已扩展为扫描 `native/crates/**/*.rs` 与 examples 下全部 `.rs`，覆盖 Native 面板用字）。