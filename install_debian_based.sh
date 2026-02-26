#!/bin/sh

sudo apt update

echo "=============================================="
echo "Installing required libraries..."
echo "=============================================="

sudo apt install -y build-essential git \
    libasound2-dev libx11-dev libxrandr-dev libxi-dev \
    libgl1-mesa-dev libglu1-mesa-dev libxcursor-dev \
    libxinerama-dev libwayland-dev libxkbcommon-dev \
    libboost-all-dev

echo "=============================================="
echo "Cloning raylib..."
echo "=============================================="

git clone --depth 1 https://github.com/raysan5/raylib.git raylib
cd raylib/src
echo "=============================================="
echo "Compiling and installing raylib..."
echo "=============================================="
make PLATFORM=PLATFORM_DESKTOP
sudo make install
