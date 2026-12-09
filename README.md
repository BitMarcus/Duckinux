# Duckinux

**Duckinux** — A duck-themed Linux distribution.  
*Quack the system.*

![Duckinux Logo Placeholder](assets/logo/duckinux-logo.svg)

## Vision

Duckinux is a fun, polished, and usable Linux desktop experience centered around a friendly duck theme.  
It aims to be approachable for everyday use while embracing playful branding, custom theming, and a cohesive visual identity.

### Design Goals

- **Cute but usable** — Rubber duck / mallard aesthetic that still feels like a serious desktop
- **Complete theming** — GRUB, Plymouth, login screen, GTK, icons, wallpapers, sounds
- **Easy to try** — Live ISO + simple installer (Calamares)
- **Reproducible** — Build scripts and clear documentation so anyone can rebuild

## Project Status

**Phase 0 – Foundation** (current)

- [x] Repository & project structure
- [ ] Visual identity (logo, color palette, mascot)
- [ ] Desktop theme package (GTK + icons + wallpapers)
- [ ] Boot theme (GRUB + Plymouth)
- [ ] Live ISO build system (Cubic / live-build)
- [ ] First public live ISO release

## Repository Layout

```
Duckinux/
├── assets/                 # Logos, wallpapers, icons, sounds, mockups
│   ├── logo/
│   ├── wallpapers/
│   ├── icons/
│   └── sounds/
├── themes/
│   ├── gtk/                # GTK theme
│   ├── icons/              # Icon theme
│   ├── grub/               # GRUB theme
│   ├── plymouth/           # Boot splash
│   └── greeter/            # Login screen theme
├── packages/               # Packaging (deb, etc.)
├── build/                  # ISO / live-build / Cubic configs
├── docs/                   # Design docs, build guides, roadmap
├── branding/               # os-release, issue, plymouth branding text
└── scripts/                # Helper scripts
```

## Quick Start (for contributors)

### 1. Desktop Theme (installable on existing Ubuntu/Debian)

Coming soon — a simple `.deb` or install script that drops the Duckinux theme on any GNOME/KDE/XFCE system.

### 2. Building the ISO

We will support two paths:

- **Cubic** (recommended for beginners) – Ubuntu-based remix
- **live-build** (Debian) – more reproducible and scriptable

Detailed instructions will live in `docs/building.md`.

## Color Palette (draft)

| Role          | Hex       | Notes                    |
|---------------|-----------|--------------------------|
| Primary       | `#F4C430` | Golden duck yellow       |
| Accent        | `#FF8C00` | Orange beak / feet       |
| Water / Blue  | `#4A90A4` | Pond / calm blue         |
| Dark          | `#1A1F2E` | Dark mode background     |
| Light         | `#FFF8E7` | Cream / paper            |
| Success       | `#7CB342` | Pond green               |

## Mascot Ideas

- Friendly rubber duck with a subtle Linux/tux influence
- Stylized mallard for a slightly more “serious” look
- Pixel-art version for boot screens and terminal

## Contributing

Contributions are very welcome!

1. Open an issue describing what you’d like to work on
2. Fork the repo and create a feature branch
3. Submit a pull request

See `docs/CONTRIBUTING.md` (coming soon).

## License

This project is licensed under the **GNU General Public License v3.0** (or later).  
See the [LICENSE](LICENSE) file for details.

Artwork and branding assets may have additional terms (to be clarified).

## Credits & Inspiration

- The broader Linux theming community
- Existing fun distros and spins
- Everyone who loves ducks

---

**Quack.**  
*Made with ❤️ and too many rubber ducks.*
