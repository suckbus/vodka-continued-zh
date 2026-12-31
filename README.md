# Vodka Continued 覆盖层汉化（F9 / F10 / F1 / 通知）

给 Vodka Continued 游戏内覆盖层（F9 性能面板、F10 设置菜单、F1 路径追踪菜单、顶部通知/限帧条/着色器进度）及 Native 渲染器面板做的简体中文汉化补丁 + 预编译 `vodka-continued.exe` 与 `native\hustler_game.dll`。

> **非官方汉化。** 与 Vodka Continued 分支维护者、VODKA 作者 skuza 及上游项目无关，不是官方发行版，也不包含任何游戏文件。问题请提到本仓库的 Issues，不要去上游反馈。

> 作者 B 站：[DDBirds](https://space.bilibili.com/192426856)

## 版本对照

| Vodka Continued 版本 | 覆盖层 | 补丁 | 说明 | 汉化版产物 |
|---|---|---|---|---|
| **1.1.5** | `larp-overlay` + `hustler_game.dll`（修复版：Native 崩溃/显存占用/显卡停止诊断、Legacy 后台着色器内存；覆盖层界面与 1.1.4 相同，8 分页 + F1 路径追踪） | [`v1.1.5/vodka-continued-zh-1.1.5.patch`](v1.1.5/vodka-continued-zh-1.1.5.patch) · 60 文件 +2,236/−1,887 | [v1.1.5/NOTES.md](v1.1.5/NOTES.md) | Release 附件 · `vodka-continued-zh-1.1.5.zip`（`vodka-continued.exe` 44,402,688 B · `9dd7776a…d9299`；`native\hustler_game.dll` 12,578,816 B） |
| 1.1.4 | `larp-overlay` + `hustler_game.dll`（Legacy 8 分页：新增「路径追踪」分页与 F1 路径追踪菜单；Native 渲染器成为默认，含独立面板文案） | [`v1.1.4/vodka-continued-zh-1.1.4.patch`](v1.1.4/vodka-continued-zh-1.1.4.patch) · 60 文件 +2,236/−1,887 | [v1.1.4/NOTES.md](v1.1.4/NOTES.md) | 历史版本 · `vodka-continued-zh-1.1.4.zip`（`vodka-continued.exe` 44,402,176 B · `24ff0933…7b333`；`native\hustler_game.dll` 12,497,920 B） |

本仓库只维护 Vodka Continued 分支的覆盖层汉化，原版 VODKA `0.9.x` 及更早版本由另一个仓库维护，两者补丁与预编译文件不能混用。

**1.1.5 必须同时替换两个文件**：Vodka Continued 1.1.4 起新增 Native 渲染器（RTX / RX 9000 新装默认启用）、路径追踪与 F1 菜单，1.1.5 沿用；Legacy 模式的 F9/F10 与启动器入口在 `vodka-continued.exe`，Native 渲染器的 F9/F10/通知面板在 `native\hustler_game.dll`。只换 exe 时 Native 模式仍为英文，只换 DLL 则旧 exe 仍显示英文。

**1.1.5 适配说明**：1.1.5 的 31 个文件变更集中在上游 Native 渲染器内部与 Legacy 后台着色器内存管理，与汉化涉及的 58 个源码文件无重叠，覆盖层界面文案未新增或改动；`v1.1.5` 补丁可直接干净应用到 `vodka-continued-1.1.5`（0 冲突），仅更新了预览示例的版本号并重新编译验证。

## 预览

### v1.1.5

| F9 性能面板 | F10 设置菜单（默认页） | F10 路径追踪 | F1 路径追踪菜单 |
|---|---|---|---|
| ![F9 完整面板](v1.1.5/preview/F9-完整面板.png) | ![F10 画面](v1.1.5/preview/F10-画面.png) | ![F10 路径追踪](v1.1.5/preview/F10-路径追踪.png) | ![F1 路径追踪](v1.1.5/preview/F1-路径追踪.png) |

其余样张（F10 手柄 / 高级、F9 简洁面板 / Native 完整面板、通知-显存告警 / 着色器进度 / 限帧条）共 11 张见 [`v1.1.5/preview/`](v1.1.5/preview/)。

### v1.1.4（历史版本）

| F9 性能面板 | F10 设置菜单（默认页） | F10 路径追踪 | F1 路径追踪菜单 |
|---|---|---|---|
| ![F9 完整面板](v1.1.4/preview/F9-完整面板.png) | ![F10 画面](v1.1.4/preview/F10-画面.png) | ![F10 路径追踪](v1.1.4/preview/F10-路径追踪.png) | ![F1 路径追踪](v1.1.4/preview/F1-路径追踪.png) |

其余样张（F10 手柄 / 高级、F9 简洁面板 / Native 完整面板、通知-显存告警 / 着色器进度 / 限帧条）共 11 张见 [`v1.1.4/preview/`](v1.1.4/preview/)。

## 安装

1. 用官方 `vodka-continued-win64.zip` / 安装器（或启动器内置更新）完整安装 **1.1.5**（保留 `settings.ini` / `bindings.ini` 与缓存；建议使用独立目录，避免与原版 VODKA 的本地配置/参数冲突）。
2. 备份安装目录下的 `vodka-continued.exe` → `vodka-continued.exe.orig`，以及 `native\hustler_game.dll` → `native\hustler_game.dll.orig`。
3. 下载 Release 附件 `vodka-continued-zh-1.1.5.zip`，直接解压到安装根目录覆盖（包内已按 `vodka-continued.exe` 与 `native/hustler_game.dll` 放好路径）；或手动把两个附件文件复制到对应位置。**两个文件都必须替换**——1.1.5 新装默认用 Native 渲染器，只换 exe 时 Native 面板仍为英文。
4. 进游戏按 F9 / F10 / F1 检查；要回滚就把两个 `.orig` 改回原名。

汉化版 `vodka-continued.exe` 是自编译（未用官方 PGO，比官方 45,882,880 B 小约 1.41 MiB），已内嵌官方构建标记 `c978c8851fe6-20261230161736`（不会触发启动器 custom/dev 警告），`LARP_*` 环境变量、命令行、配置文件与官方完全兼容；`shader-key` 清单校验通过。完整哈希见 [`v1.1.5/NOTES.md`](v1.1.5/NOTES.md)。

> 官方启动器自带简体中文，本汉化只覆盖游戏内 F9 性能面板、F10 设置菜单、F1 路径追踪菜单、顶部通知/限帧条/着色器进度及 Native 渲染器对应面板。

## 汉化了什么 / 没汉化什么

- **已汉化**：
  - Legacy 覆盖层：F10 全部 **8 个分页**（画面、显示、操控、按键绑定、手柄、DualSense、高级、**路径追踪**；全部设置项标签/说明/取值、分组标题与状态行）、F1 路径追踪菜单（档位/画质/预设/接管项/快捷键）、F9 性能面板（全部标签、显存池名、FrameWarp 备注、显存目标/预算后缀等）、顶部通知与建议、限帧条、着色器编译进度、F10 底部状态行。
  - Native 渲染器：`native/crates/hustler-pc/src/panels/*` 的 F9/F10/通知/等待/进度/设置面板，及 `native/crates/larp-game/src/settings.rs` 的设置标签与说明（含 8 条 Native 专属设置：曝光（EV）、垂直同步、菜单不透明度、性能面板不透明度、性能面板位置（旧）、光线重建预设、纹理 Mip 偏移、显存预算（MiB））。
- **未汉化**：
  - Native 着色器准备阶段的 GDI 点阵进度条（`native/crates/larp-gpu/src/overlay.rs` + `pipeline/make.rs` 的 `progress_panel`，点阵字库不支持中文，保留英文；只在着色器准备阶段短暂显示，不影响 F9/F10）。
  - `tracing` 日志与命令行输出；`settings.ini` / `bindings.ini` 的键名与取值保持英文（只有显示层译为中文，保证与官方配置兼容）。
  - 品牌与键位名保留英文：DLSS、FSR、XeSS、NVIDIA Reflex、AMD Anti-Lag 2、DualSense、DualSense Edge、Xbox、Page Up 等；启动器界面本身已自带简体中文。

每版的完整清单、文件哈希、已知事项见 [`v1.1.5/NOTES.md`](v1.1.5/NOTES.md) / [`v1.1.4/NOTES.md`](v1.1.4/NOTES.md)。1.1.5 新增的 `DXGI_ERROR_DEVICE_*` / `DRED` / 系统内存诊断文本只写入日志和崩溃记录，不进入覆盖层界面，因此保持英文。

## 从源码构建

依赖：Git、Rust（rustup，仓库锁定 1.98.1）、VS 2022 Build Tools（C++ x64）、Windows SDK（含 `dxc.exe`）、PowerShell（首次获取 FidelityFX SDK v2.4.0 源码）；仅在 Windows x64 上构建。

上游仓库地址不在此列出，`build.sh` 不会自动下载源码，需要自备对应 tag 的源码目录：

```bash
# 传入已准备好的 vodka-continued-1.1.5 源码目录（首次会自动套用补丁并编译）
bash build.sh 1.1.5 /path/to/vodka-continued-1.1.5

# 源码目录已经打好补丁时直接增量编译（保留 target/ 缓存）
bash build.sh 1.1.5 /path/to/vodka-continued-zh-115

# 如自备了可用的源码仓库地址，也可设置 VODKA_UPSTREAM_URL 让脚本克隆对应 tag
VODKA_UPSTREAM_URL="<Vodka Continued 源码地址>" bash build.sh 1.1.5
```

1.1.4 仍可用 `bash build.sh 1.1.4 /path/to/vodka-continued-1.1.4` 重建。

产物：`<源码目录>/target/x86_64-pc-windows-msvc/release/vodka.exe`（改名 `vodka-continued.exe`）与 `<源码目录>/native/target/x86_64-pc-windows-msvc/release/hustler_game.dll`，脚本会打印大小与 SHA-256。

| 环境变量 | 说明 |
|---|---|
| `VODKA_RUST_TOOLCHAIN` | 覆盖仓库 `rust-toolchain.toml` 锁定的 Rust 版本（如 `stable`）；不设则用锁定的 1.98.1 |
| `VODKA_UPSTREAM_URL` | 自备可用的 Vodka Continued 源码仓库地址；仅在源码目录不存在且设置了本变量时才会执行克隆 |
| `VODKA_BUILD_ID` | 嵌入 exe 的构建标记；1.1.5 默认 `c978c8851fe6-20261230161736`、1.1.4 默认 `0209b943fd2b-20261229171539`（均为官方标记）。手动 `cargo build` 不设会写 `dev`，导致启动器报 custom/dev 警告 |
| `RUSTFLAGS` | 主程序默认 `-C target-cpu=x86-64-v3`（AVX2 及以上）；可改成 `-C target-cpu=native` 或留空 |
| `DXC` | `dxc.exe` 路径；默认自动查找 `Windows Kits\10\bin\10.*\x64\dxc.exe` |

手动方式（不用脚本，需自备 `vodka-continued-1.1.5` 源码目录）：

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

改文案后补字：

```bash
pip install fonttools
python tools/mk_cjk_font.py .build/vodka-continued-1.1.5 "NotoSansSC[wght].ttf"
```

`tools/mk_cjk_font.py` 会扫描源码树里 `crates/*/src`、`apps/larp/src`、`native/crates/**/src` 与 examples 下全部 `.rs` 的非 ASCII 字符，重新生成 `crates/larp-overlay/assets/NotoSansSC.ttf`；改完文案重跑脚本并重新执行 `build.sh`。

## 目录结构

```
vodka-continued-zh/
├─ build.sh                       一键套补丁 + 编译（参数：1.1.5 / 1.1.4；同时编译 native DLL）
├─ v1.1.5/
│  ├─ vodka-continued-zh-1.1.5.patch   针对上游 tag vodka-continued-1.1.5 的补丁（含 NotoSansSC.ttf 与 zh_preview.rs）
│  ├─ NOTES.md                    1.1.5 适配核查、汉化范围、哈希、替换/回滚、构建说明
│  └─ preview/                    larp-overlay 实际渲染出的中文样张（11 张）
├─ v1.1.4/
│  ├─ vodka-continued-zh-1.1.4.patch   针对上游 tag vodka-continued-1.1.4 的补丁
│  ├─ NOTES.md
│  └─ preview/                    11 张
├─ tools/                         字库/子集字体生成脚本（维护时使用）
├─ CHANGELOG.md
├─ THIRD_PARTY_NOTICES.md
└─ LICENSE                        GPL-3.0（全文）
```

## 发布 Release 时的清单

- 附件：`vodka-continued-zh-1.1.5.zip`（内含 `vodka-continued.exe` 与 `native/hustler_game.dll`，保持 `native/` 目录），Release 标题/tag 标明版本，说明里写上表 SHA-256；不要分发上游官方完整 zip 包。
- 在 Release 说明里写明对应源码构成：上游 tag `vodka-continued-1.1.5` 源码 + 本仓库对应补丁 + `build.sh`，满足 GPL-3.0 对二进制发布“提供对应源码”的要求。
- `NOTES.md` 里的表格已包含官方包、官方 exe/DLL、汉化版 exe/DLL 与 zip 的大小与 SHA-256，可直接引用。

## 许可与致谢

- **致谢**：感谢 VODKA 作者 skuza 及 VODKA 项目贡献者开源的覆盖层与工具链；感谢 Vodka Continued 分支维护者及贡献者。
- 本汉化补丁为 Vodka Continued / VODKA 的衍生作品，随上游采用 **GPL-3.0-or-later**，见 [LICENSE](LICENSE)；上游版权归 skuza、Vodka Continued 分支维护者及 VODKA 项目贡献者所有。
- 其他第三方组件与完整声明见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
- 中文字体：内嵌 **Noto Sans SC** 子集（SIL Open Font License 1.1，来自 [google/fonts](https://github.com/google/fonts/tree/main/ofl/notosanssc)）。

---

### English summary

Unofficial Simplified Chinese localization for the in-game overlay (F9 perf HUD, F10 settings menu, F1 path-tracing menu, notifications) and Native renderer panels of Vodka Continued 1.1.5. For 1.1.5, replace both `vodka-continued.exe` and `native/hustler_game.dll` in a complete official 1.1.5 install (the `vodka-continued-zh-1.1.5.zip` Release asset contains both with the correct paths), because the Native renderer is the default on new installs. Building from source requires a local copy of the upstream `vodka-continued-1.1.5` tag tree: `bash build.sh 1.1.5 /path/to/vodka-continued-1.1.5` (also builds `native/hustler_game.dll`; embeds the official 1.1.5 build stamp `c978c8851fe6-20261230161736`). 1.1.5 keeps the same overlay UI as 1.1.4; its changes are Native crash/memory fixes and diagnostics. Licensed under GPL-3.0-or-later, same as upstream. Not affiliated with the Vodka Continued branch or the VODKA project.