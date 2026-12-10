# Building Duckinux 0.1 ISO

This is the official way to create a bootable Duckinux 0.1 live ISO.

## Requirements

- Ubuntu 24.04 or 25.04 host (recommended)
- ~20 GB free disk space
- Cubic installed
- Official Ubuntu Desktop 24.04 ISO

## Step-by-step

### 1. Install Cubic

```bash
sudo apt-add-repository ppa:cubic-wizard/release
sudo apt update
sudo apt install --no-install-recommends cubic
```

### 2. Download Ubuntu ISO

Get the latest Ubuntu 24.04 LTS Desktop ISO from:
https://ubuntu.com/download/desktop

### 3. Start Cubic

- Open Cubic
- Choose a project folder (e.g. `~/duckinux-iso`)
- Select the Ubuntu ISO
- Click through until you reach the **chroot terminal**

### 4. Apply Duckinux

In the chroot terminal:

```bash
apt update
apt install -y git

git clone https://github.com/BitMarcus/Duckinux.git /tmp/duckinux
cd /tmp/duckinux

bash build/cubic/apply-branding.sh

# Optional cleanup
rm -rf /tmp/duckinux
apt clean
```

### 5. Generate the ISO

- Continue in Cubic
- Set the volume name / disk name to **Duckinux 0.1**
- Generate the ISO

### 6. Test

Boot the resulting ISO in a virtual machine first:

```bash
qemu-system-x86_64 -m 2048 -cdrom Duckinux*.iso -boot d
```

Or use VirtualBox / GNOME Boxes.

When happy, flash it to USB with balenaEtcher, dd, or Ventoy.

## After first boot

```bash
cat /etc/os-release
ducksay "It works"
```

You should see Duckinux branding and the pixel duck.

## Troubleshooting

- If `ducksay` is missing, the branding script did not run correctly.
- Always test in a VM before writing to USB.
- Keep the ISO name short and simple.
