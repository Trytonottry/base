#!/bin/bash
# build-iso.sh — One-click script to build WednesdayOS ISO using mkarchiso
# Usage: sudo ./build-iso.sh

set -e  # Exit on any error

if [[ $EUID -ne 0 ]]; then
  echo "This script must be run as root (use sudo)."
  exit 1
fi

echo "Installing archiso..."
pacman -Sy --noconfirm archiso

echo "Building ISO..."
mkarchiso -v

echo "Done! Check the 'out' directory for the ISO image."
