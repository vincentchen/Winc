#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-dev}"
OUTPUT_NAME="winc-kylin-v10-${TAG}"
BUILD_DIR="build/${OUTPUT_NAME}"

rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}/bin"
mkdir -p "${BUILD_DIR}/share/applications"
mkdir -p "${BUILD_DIR}/share/icons/hicolor/256x256/apps"

# 主程序
cp target/release/winc "${BUILD_DIR}/bin/"

# 按需复制资源，按上游实际存放路径调整
# cp assets/icon.png "${BUILD_DIR}/share/icons/hicolor/256x256/apps/winc.png"

cat > "${BUILD_DIR}/share/applications/winc.desktop" <<EOF
[Desktop Entry]
Name=Winc
Exec=${PWD}/${BUILD_DIR}/bin/winc
Type=Application
Categories=Utility;
EOF

TAR_FILE="${OUTPUT_NAME}.tar.gz"
tar -czf "${TAR_FILE}" -C build "${OUTPUT_NAME}"

echo "Package generated: ${TAR_FILE}"
