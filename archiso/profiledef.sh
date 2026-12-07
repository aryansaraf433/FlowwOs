#!/usr/bin/env bash
# Flowwos archiso profile definition

iso_name="flowwos"
iso_label="FLOWWOS_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Flowwos Project <https://flowwos.org>"
iso_application="Flowwos Live & Installable Desktop"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="flowwos"
buildmodes=('iso')
bootmodes=(
  'bios.syslinux.mbr'
  'bios.syslinux.eltorito'
  'uefi-ia32.grub.esp'
  'uefi-x64.grub.esp'
  'uefi-ia32.grub.eltorito'
  'uefi-x64.grub.eltorito'
)
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86' '-b' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long=31')

file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/usr/local/bin/flowwos-firstboot"]="0:0:755"
  ["/usr/local/bin/flowwos-open"]="0:0:755"
  ["/usr/local/bin/flowwos-winapps-setup"]="0:0:755"
  ["/usr/local/bin/flowwos-waydroid-setup"]="0:0:755"
  ["/usr/local/bin/flowwos-drivers"]="0:0:755"
)
