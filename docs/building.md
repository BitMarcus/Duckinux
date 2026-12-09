# Building Duckinux

This document will contain detailed instructions for building Duckinux ISOs.

## Recommended Path for Beginners: Cubic (Ubuntu-based)

1. Install Cubic on an Ubuntu system:
   ```bash
   sudo apt-add-repository ppa:cubic-wizard/release
   sudo apt update
   sudo apt install --no-install-recommends cubic
   ```

2. Download the latest Ubuntu Desktop ISO (LTS preferred).

3. Launch Cubic, select a project directory, and point it at the Ubuntu ISO.

4. In the chroot terminal that Cubic provides:
   - Install the Duckinux theme packages (once they exist)
   - Apply branding files from `branding/`
   - Optionally install extra packages

5. Customize the ISO name, volume ID, etc. to "Duckinux".

6. Generate the ISO.

Detailed step-by-step with screenshots will be added once the theme packages are ready.

## Advanced Path: Debian live-build

Coming soon.

## Testing

Always test the resulting ISO in a virtual machine (VirtualBox, QEMU/KVM, GNOME Boxes, etc.) before writing to USB.
