#!/usr/bin/env sh

set -e

echo "Installing Lua build dependencies..."

if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y build-essential autoconf
elif command -v yum >/dev/null 2>&1; then
    sudo yum install -y gcc gcc-c++ make autoconf
elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y gcc gcc-c++ make autoconf
elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -S --noconfirm base-devel autoconf
else
    echo "Warning: No supported package manager found. You may need to install build tools manually."
fi

echo "Dependency installation complete."