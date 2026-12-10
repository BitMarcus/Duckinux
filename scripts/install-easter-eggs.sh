#!/bin/bash
# Simple installer for Duckinux easter eggs (for testing on an existing system)

set -e

echo "Installing Duckinux easter eggs..."

# ducksay
sudo cp easter-eggs/ducksay /usr/local/bin/ducksay
sudo chmod +x /usr/local/bin/ducksay

# Optional: add a silly alias
if ! grep -q "alias quack=" ~/.bashrc 2>/dev/null; then
  echo 'alias quack="echo Quack!"' >> ~/.bashrc
fi

echo "Done. Try: ducksay Hello"
echo "Quack."
