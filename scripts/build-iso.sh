#!/usr/bin/env bash
# Build Flowwos bootable ISO using mkarchiso (run on Arch Linux as root)
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="${ROOT_DIR}/archiso"
AIROOTFS="${PROFILE_DIR}/airootfs"
WORK_DIR="${ROOT_DIR}/work"
OUT_DIR="${ROOT_DIR}/out"

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "Error: mkarchiso not found. Install it with: sudo pacman -S archiso"
  exit 1
fi

echo "[Flowwos] Staging Calamares, Fluid Glass QML shell, App Worlds, and System Apps..."
if [[ ! -d "${PROFILE_DIR}/syslinux" ]] && [[ -d "/usr/share/archiso/configs/releng/syslinux" ]]; then
  cp -r "/usr/share/archiso/configs/releng/syslinux" "${PROFILE_DIR}/syslinux"
  sed -i 's/Arch Linux/Flowwos/g; s/vmlinuz-linux\b/vmlinuz-linux-zen/g; s/initramfs-linux\.img/initramfs-linux-zen.img/g' "${PROFILE_DIR}/syslinux/"*.cfg || true
fi
mkdir -p \
  "${AIROOTFS}/etc/calamares" \
  "${AIROOTFS}/usr/share/flowwos/shell" \
  "${AIROOTFS}/usr/share/flowwos/apps" \
  "${AIROOTFS}/usr/share/applications" \
  "${AIROOTFS}/usr/local/bin" \
  "${AIROOTFS}/etc/xdg"

cp -r "${ROOT_DIR}/calamares/." "${AIROOTFS}/etc/calamares/"
cp -r "${ROOT_DIR}/shell/." "${AIROOTFS}/usr/share/flowwos/shell/"
cp -r "${ROOT_DIR}/apps/." "${AIROOTFS}/usr/share/flowwos/apps/"
cp -f "${ROOT_DIR}/app-worlds/bin/"* "${AIROOTFS}/usr/local/bin/"
cp -f "${ROOT_DIR}/apps/drivers/flowwos-drivers" "${AIROOTFS}/usr/local/bin/"
cp -f "${ROOT_DIR}/app-worlds/mime/flowwos-handlers.desktop" "${AIROOTFS}/usr/share/applications/"
cp -f "${ROOT_DIR}/apps/keybinds/task-manager.conf" "${AIROOTFS}/etc/xdg/kglobalshortcutsrc"

chmod +x "${AIROOTFS}/usr/local/bin/"*

echo "[Flowwos] Building ISO with mkarchiso..."
rm -rf "${WORK_DIR}"
mkdir -p "${OUT_DIR}"
mkarchiso -v -w "${WORK_DIR}" -o "${OUT_DIR}" "${PROFILE_DIR}"

echo "[Flowwos] ISO built in ${OUT_DIR}/"
