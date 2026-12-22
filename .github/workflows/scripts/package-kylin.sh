#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-dev}"
OUTPUT_NAME="winc-kylin-v10-${TAG}"
BUILD_DIR="build/${OUTPUT_NAME}"

rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}/bin"
mkdir -p "${BUILD_DIR}/share/applications"
mkdir -p "${BUILD_DIR}/share/icons/hicolor/256x256/apps"

# 主程序和终端辅助进程
install -m 755 target/release/winc "${BUILD_DIR}/bin/winc"
install -m 755 target/release/winc-pty "${BUILD_DIR}/bin/winc-pty"

# 图标（由 `cargo xtask icons` 生成）
if [[ -f target/release/bundle/icons/winc.png ]]; then
  install -m 644 target/release/bundle/icons/winc.png \
    "${BUILD_DIR}/share/icons/hicolor/256x256/apps/winc.png"
fi

if [[ -f release/linux/winc.desktop ]]; then
  install -m 644 release/linux/winc.desktop \
    "${BUILD_DIR}/share/applications/winc.desktop"
else
  cat > "${BUILD_DIR}/share/applications/winc.desktop" <<EOF
[Desktop Entry]
Name=Winc
Comment=A lighter, faster desktop code editor
Exec=winc %F
Icon=winc
Type=Application
Terminal=false
Categories=Development;TextEditor;
StartupNotify=true
StartupWMClass=winc
EOF
fi

TAR_FILE="winc-kylin-v10-${TAG}.tar.gz"
tar -czf "${TAR_FILE}" -C build "${OUTPUT_NAME}"

echo "Package generated: ${TAR_FILE}"
