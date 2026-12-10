#!/bin/bash
# Duckinux 0.1 – Apply branding inside Cubic chroot
# Run this from the root of the cloned Duckinux repo inside the chroot.

set -e

echo "========================================"
echo "  Applying Duckinux 0.1 branding..."
echo "========================================"

# Safety check
if [ ! -f branding/os-release ]; then
  echo "Error: branding/os-release not found."
  echo "Make sure you are inside the Duckinux repo."
  exit 1
fi

# Branding
cp branding/os-release /etc/os-release
cp branding/issue /etc/issue
cp branding/motd /etc/motd

# Hostname
echo "duckinux" > /etc/hostname

# Easter eggs
cp easter-eggs/ducksay /usr/local/bin/ducksay
chmod +x /usr/local/bin/ducksay

# Optional: tiny quack alias for root and new users later
if [ -f /etc/bash.bashrc ]; then
  if ! grep -q "alias quack=" /etc/bash.bashrc; then
    echo '' >> /etc/bash.bashrc
    echo '# Duckinux' >> /etc/bash.bashrc
    echo 'alias quack="echo Quack!"' >> /etc/bash.bashrc
  fi
fi

echo ""
echo "Duckinux branding applied successfully."
echo "You can now finish the Cubic ISO generation."
echo "Quack."
