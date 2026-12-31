#!/usr/bin/env bash
# 从官方源码 + 本仓库补丁重建 Vodka Continued 覆盖层汉化版（Windows x64）
#
# 用法：
#   bash build.sh 1.1.5 [源码目录]
#   bash build.sh 1.1.4 [源码目录]
#
# 源码目录默认为 .build/vodka-continued-<版本>（已被 .gitignore 忽略），需自备对应版本（tag）的源码：
#   将已克隆/解压的源码目录作为第二个参数传入，或设置 VODKA_UPSTREAM_URL 让脚本自动 git clone 对应 tag；
#   未打过补丁会 git apply --binary 补丁；已打过补丁则直接增量编译（保留 target/，约 5–7 分钟）。
#
# 环境变量（均可选）：
#   VODKA_UPSTREAM_URL   自备可用的 Vodka Continued 源码仓库地址（源码目录不存在时才会用它克隆对应 tag）
#   VODKA_RUST_TOOLCHAIN 覆盖 rust-toolchain.toml 锁定的版本，如 stable
#   RUSTFLAGS            主程序默认 "-C target-cpu=x86-64-v3"，可覆盖为 "-C target-cpu=native" 等
#   VODKA_BUILD_ID       嵌入 exe 的构建标记；默认嵌入对应版本的官方构建标记
#   DXC                  dxc.exe 路径；未设置时自动在 Windows Kits\10\bin 下查找
#
# 依赖：Git、Rust（rustup）、VS 2022 Build Tools（C++ x64）、Windows SDK（含 dxc.exe）、PowerShell。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
VER="${1:-}"
if [ "$VER" != "1.1.5" ] && [ "$VER" != "1.1.4" ]; then
  echo "用法：bash build.sh <1.1.5|1.1.4> [源码目录]" >&2
  exit 2
fi

PATCH="$ROOT/v$VER/vodka-continued-zh-$VER.patch"
[ -f "$PATCH" ] || { echo "缺少补丁：$PATCH" >&2; exit 1; }

REPO="${2:-$ROOT/.build/vodka-continued-$VER}"
UPSTREAM="${VODKA_UPSTREAM_URL:-}"
if [ "$VER" = "1.1.5" ]; then
  TAG="vodka-continued-1.1.5"
else
  TAG="vodka-continued-$VER"
fi

if [ ! -f "$REPO/Cargo.toml" ]; then
  if [ -z "$UPSTREAM" ]; then
    echo "未找到 Vodka Continued $TAG 源码：$REPO" >&2
    echo "请先将对应 tag 的源码目录作为第二个参数传入：bash build.sh $VER /path/to/$TAG" >&2
    echo "或设置 VODKA_UPSTREAM_URL 为可用的 Vodka Continued 源码仓库地址后重试。" >&2
    exit 1
  fi
  echo "==> 克隆 Vodka Continued $TAG 到 $REPO"
  rm -rf "$REPO"
  mkdir -p "$(dirname "$REPO")"
  git clone --depth 1 --branch "$TAG" "$UPSTREAM" "$REPO"
fi

REPO="$(cd "$REPO" && pwd)"
cd "$REPO"
if git apply --reverse --check "$PATCH" >/dev/null 2>&1; then
  echo "==> 补丁已应用，跳过"
else
  echo "==> 应用补丁 $(basename "$PATCH")"
  git apply --binary --whitespace=nowarn "$PATCH"
fi

# 仓库 rust-toolchain.toml 锁定的版本若本机没有，可用 VODKA_RUST_TOOLCHAIN=stable 覆盖
if [ -n "${VODKA_RUST_TOOLCHAIN:-}" ]; then
  export RUSTUP_TOOLCHAIN="$VODKA_RUST_TOOLCHAIN"
fi
export RUSTFLAGS="${RUSTFLAGS:--C target-cpu=x86-64-v3}"
# 启动器严格校验 12位hex-14位时间戳 构建标记（不匹配会弹 custom/dev 警告）。
# 默认嵌入对应官方发布版构建标记使启动器识别为同一构建；需要自定义标记时可显式传入 VODKA_BUILD_ID 覆盖。
if [ -z "${VODKA_BUILD_ID:-}" ]; then
  if [ "$VER" = "1.1.5" ]; then
    export VODKA_BUILD_ID="c978c8851fe6-20261230161736"
  else
    export VODKA_BUILD_ID="0209b943fd2b-20261229171539"
  fi
fi
export VODKA_BUILD_ID

# 自动定位 dxc.exe（取版本号最大的 Windows Kits 10）
if [ -z "${DXC:-}" ]; then
  for cand in "/c/Program Files (x86)/Windows Kits/10/bin"/10.*/x64/dxc.exe \
              "/c/Program Files/Windows Kits/10/bin"/10.*/x64/dxc.exe; do
    [ -f "$cand" ] && DXC="$cand"
  done
  if [ -z "${DXC:-}" ]; then
    echo "警告：未找到 dxc.exe，请设置 DXC=<路径>；若构建报缺少 dxc 再补装 Windows SDK。" >&2
  fi
fi
[ -n "${DXC:-}" ] && export DXC

# 1.1.4 / 1.1.5 构建需要 FidelityFX SDK v2.4.0 的帧生成源码（scripts/fetch-ffx.ps1 首次构建时下载）
# 注意检查具体文件而不是 stock 目录：build.rs 在缺文件时也会创建空的 stock 目录。
if [ ! -f "$REPO/target/ffx-fg-v2.4.0/stock/Kits/FidelityFX/api/internal/gpu/ffx_core_hlsl.h" ]; then
  echo "==> 获取 FidelityFX SDK v2.4.0 帧生成源码"
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File scripts/fetch-ffx.ps1 || \
    echo "警告：fetch-ffx.ps1 失败（需要网络），构建将缺少 FSR 3.1 帧生成修复补丁。" >&2
fi

echo "==> cargo build --release --locked -p larp --target x86_64-pc-windows-msvc"
echo "    DXC=$DXC  RUSTUP_TOOLCHAIN=${RUSTUP_TOOLCHAIN:-（仓库锁定）}  RUSTFLAGS=$RUSTFLAGS"
cargo build --release --locked -p larp --target x86_64-pc-windows-msvc

OUT="$REPO/target/x86_64-pc-windows-msvc/release/vodka.exe"
echo "==> 主程序：$OUT"
ls -l "$OUT"
sha256sum "$OUT" 2>/dev/null || true

echo "==> 编译 Native 渲染器（native/hustler_game.dll 等）"
(
  cd native
  CARGO_TARGET_DIR="$REPO/native/target" RUSTFLAGS="-Clink-arg=/PDBALTPATH:%_PDB%" \
    cargo build --release --locked --target x86_64-pc-windows-msvc \
      -p hustler-game -p hustler-shadermaker -p hustler-packtool -p vodka-native
)
NATIVE_OUT="$REPO/native/target/x86_64-pc-windows-msvc/release/hustler_game.dll"
echo "==> Native 汉化 DLL：$NATIVE_OUT"
ls -l "$NATIVE_OUT"
sha256sum "$NATIVE_OUT" 2>/dev/null || true
echo
echo "部署：把 $OUT 复制为 Vodka Continued 目录下的 vodka-continued.exe，"
echo "      把 $NATIVE_OUT 复制为 native\\hustler_game.dll（先备份官方文件为 .orig）。"