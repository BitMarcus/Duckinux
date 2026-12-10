#!/bin/bash
# Run this script inside the Cubic chroot to turn Ubuntu into Duckinux

set -e

echo "Applying Duckinux branding..."

# Branding files
cp /tmp/duckinux/branding/os-release /etc/os-release
cp /tmp/duckinux/branding/issue /etc/issue
cp /tmp/duckinux/branding/motd /etc/motd

# Easter eggs
cp /tmp/duckinux/easter-eggs/ducksay /usr/local/bin/ducksay
chmod +x /usr/local/bin/ducksay

# Hostname
echo "duckinux" > /etc/hostname

# Simple message
echo "Duckinux branding applied. Quack."
