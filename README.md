# Duckinux 0.1 (Quack)

**A silly 16-bit pixel duck Linux distribution**  
Quack the system.

```
    __
  <(o )___
   ( ._> /
    `---'
```

Duckinux is a real, bootable Linux distro based on Ubuntu, themed around chunky 16-bit pixel rubber ducks. It is intentionally goofy and imperfect.

## Status: Ready for first launch

Version **0.1 (Quack)** is ready to be built as a live ISO.

You can produce a working Duckinux ISO today using the guide below.

## Quick Build (Cubic)

1. Install Cubic on Ubuntu:
   ```bash
   sudo apt-add-repository ppa:cubic-wizard/release
   sudo apt update
   sudo apt install --no-install-recommends cubic
   ```
2. Download the official Ubuntu 24.04 Desktop ISO.
3. Open Cubic → select project folder → choose the Ubuntu ISO.
4. In the chroot terminal, run:
   ```bash
   apt update && apt install -y git
   git clone https://github.com/BitMarcus/Duckinux.git /tmp/duckinux
   cd /tmp/duckinux
   bash build/cubic/apply-branding.sh
   ```
5. Finish the Cubic wizard, name the ISO **Duckinux 0.1**, generate it.
6. Test in a VM, then write to USB.

Full instructions: [docs/building-iso.md](docs/building-iso.md)

## What you get in 0.1

- Custom branding (`os-release`, MOTD, hostname)
- `ducksay` command (pixel duck version of cowsay)
- Silly welcome messages
- Chunky 16-bit pixel aesthetic direction
- Dark navy + yellow + orange color scheme
- Ready-to-use Cubic branding script

## Colors

| Role        | Hex       |
|-------------|-----------|
| Duck Yellow | `#F4C430` |
| Beak Orange | `#FF8C00` |
| Navy        | `#1A1F2E` |
| Water Blue  | `#4A90A4` |
| Cream       | `#FFF8E7` |

## Easter Eggs

```bash
ducksay Hello from Duckinux
```

More coming in later releases.

## Project Layout

```
assets/           pixel logos & wallpapers
themes/           gtk, grub, plymouth notes
branding/         os-release, issue, motd
easter-eggs/      ducksay + helpers
build/            Cubic scripts + ISO notes
docs/             build + style guides
scripts/          install helpers
```

## License

GPLv3 — see [LICENSE](LICENSE)

---

**Duckinux 0.1 – Quack.**  
Made with big pixels and bad decisions.
