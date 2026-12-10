# Duckinux

**A real (silly) 16-bit pixel duck Linux distribution**  
Quack the system.

```
    __
  <(o )___
   ( ._> /
    `---'
```

Duckinux is a custom Linux distro based on Ubuntu, themed entirely around chunky 16-bit pixel rubber ducks. It is designed to be actually bootable as a live ISO and installable.

## Current Status

- Theme direction: locked (chunky 16-bit pixel)
- Branding files: ready
- Easter eggs: started (`ducksay` etc.)
- **ISO build system: ready to use**

You can build a real bootable Duckinux ISO today using the instructions below.

## Quick Start – Build the ISO (Recommended)

### Method 1: Cubic (easiest)

1. Use an Ubuntu 24.04 or 25.04 machine (or VM).
2. Install Cubic:
   ```bash
   sudo apt-add-repository ppa:cubic-wizard/release
   sudo apt update
   sudo apt install --no-install-recommends cubic
   ```
3. Download the official Ubuntu Desktop ISO (24.04 LTS recommended).
4. Launch Cubic → choose a project folder → select the Ubuntu ISO.
5. When you reach the chroot terminal, run the branding script from this repo (see `build/cubic/`).
6. Customize name to **Duckinux**, generate the ISO.
7. Test the ISO in VirtualBox / QEMU / GNOME Boxes.

Full step-by-step: **[docs/building-iso.md](docs/building-iso.md)**

### Method 2: Debian live-build (more advanced / reproducible)

See `build/live-build/`.

## Features

- Full pixel-duck visual identity
- Custom branding (`os-release`, MOTD, etc.)
- `ducksay` and other easter eggs
- Dark theme with yellow/orange accents
- Planned: GRUB theme, Plymouth splash, more ducks

## Colors

| Role          | Hex       |
|---------------|-----------|
| Duck Yellow   | `#F4C430` |
| Beak Orange   | `#FF8C00` |
| Navy          | `#1A1F2E` |
| Water Blue    | `#4A90A4` |
| Cream         | `#FFF8E7` |

## Repo Structure

```
assets/           pixel art
themes/           gtk, grub, plymouth, icons
branding/         os-release, issue, motd
easter-eggs/      ducksay + secrets
build/            Cubic + live-build configs
docs/             how to build the real ISO
scripts/          helpers
```

## License

GPLv3

---

Quack.
