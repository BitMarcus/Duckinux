# Building a Real Duckinux ISO

This guide turns the Duckinux repo into an actual bootable operating system.

## Recommended: Cubic (Ubuntu-based)

Cubic is the easiest way to create a custom Ubuntu ISO.

### 1. Prepare your build machine

- Ubuntu 24.04 or 25.04 (host)
- At least 20 GB free space
- Good internet connection

Install Cubic:

```bash
sudo apt-add-repository ppa:cubic-wizard/release
sudo apt update
sudo apt install --no-install-recommends cubic
```

### 2. Get the base ISO

Download the official Ubuntu Desktop ISO:

- https://ubuntu.com/download/desktop

Prefer the latest LTS (24.04).

### 3. Start Cubic

1. Open Cubic.
2. Choose a project directory (e.g. `~/duckinux-build`).
3. Select the Ubuntu ISO you downloaded.
4. Click Next through the pages until you reach the **chroot terminal**.

### 4. Apply Duckinux branding inside the chroot

In the Cubic chroot terminal, run:

```bash
# Update and install basics
apt update
apt install -y git curl

# Clone Duckinux
git clone https://github.com/BitMarcus/Duckinux.git /tmp/duckinux
cd /tmp/duckinux

# Apply branding
cp branding/os-release /etc/os-release
cp branding/issue /etc/issue
cp branding/motd /etc/motd

# Install easter eggs
cp easter-eggs/ducksay /usr/local/bin/ducksay
chmod +x /usr/local/bin/ducksay

# Optional: set a simple hostname
echo "duckinux" > /etc/hostname

# Clean up
rm -rf /tmp/duckinux
apt clean
```

You can also install extra packages here if you want (pixel fonts, etc.).

### 5. Finish the ISO in Cubic

- Continue through Cubic’s pages.
- Set the disk name / volume ID to something like `Duckinux 0.1`.
- Generate the ISO.

Cubic will create a new `.iso` file in your project folder.

### 6. Test it

Boot the ISO in a virtual machine first:

```bash
# Example with QEMU
qemu-system-x86_64 -m 2048 -cdrom Duckinux-*.iso -boot d
```

Or use VirtualBox / GNOME Boxes / virt-manager.

Once it works, write it to a USB stick with `balenaEtcher`, `dd`, or `Ventoy`.

## Alternative: Debian live-build

For a more reproducible and scriptable build, use Debian’s `live-build`.

See the files in `build/live-build/` (coming next).

## Notes

- The first versions will still look mostly like Ubuntu underneath, just with Duckinux branding and easter eggs.
- Full custom GTK theme, GRUB theme, and Plymouth theme will be added in later builds.
- Keep the pixel ducks goofy.
