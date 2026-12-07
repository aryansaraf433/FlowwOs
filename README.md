# Flowwos

Arch Linux-based desktop operating system featuring the **Fluid Glass** QML shell, **3 RAM-tier SDDM sessions**, **Calamares 4-step dual-boot installer**, and **4 invisible App Worlds** (Windows, Android, macOS, and Linux).

## Directory Structure

- `archiso/` — Complete `mkarchiso` profile (`linux-zen`, GRUB + `os-prober`, SDDM sessions, `zram-generator`, `packages.x86_64`, `pacman.conf` with `[chaotic-aur]`, and `flowwos-firstboot`).
- `calamares/` — 4-step installer workflow (*Start* → *Install next to Windows* → *Copy progress* → *Restart*) and `flowwos` branding.
- `shell/` — **Fluid Glass** Qt6/QML shell (`FlowTheme.qml`, `TopBar.qml`, `FloatingDock.qml`, `StartMenu.qml`, `ControlCenter.qml`, `Launchpad.qml`, `LockScreen.qml`, `FlowShell.qml`).
- `app-worlds/` — Smart MIME-type router (`flowwos-open`) and setup scripts for Wine/UMU, QEMU/KVM WinApps, Waydroid multi-window, Darling, and Distrobox.
- `apps/` — Unified App Store (`FlowStore.qml`), plain-English Settings (`FlowSettings.qml`), GPU Driver Manager (`flowwos-drivers`), and `Ctrl + Shift + Esc` Mission Center binding.
- `scripts/build-iso.sh` — Stages all components into `archiso/airootfs/` and builds `out/flowwos-*.iso`.
- `.github/workflows/build-iso.yml` — Zero-local-setup GitHub Actions workflow that builds and uploads `flowwos-iso`.

## Building the ISO on Windows

### Option A: Docker Desktop (Fastest Local Build)
```powershell
docker run --rm -it --privileged -v "${PWD}:/work" -w /work archlinux:latest bash
```
Inside the container:
```bash
pacman -Syu --noconfirm archiso
chmod +x scripts/build-iso.sh
./scripts/build-iso.sh
```

### Option B: GitHub Actions (Zero Local Setup)
Push the `flowwos` folder as a GitHub repo and trigger **Build Flowwos ISO** in the **Actions** tab to download the `.iso` artifact.

## Testing in QEMU (4 GB RAM + 3D Acceleration)

```powershell
qemu-system-x86_64 -machine pc -accel whpx,kernel-irqchip=off -m 4G -smp 4 -vga virtio -display sdl,gl=on -cdrom out\flowwos-*.iso
```
