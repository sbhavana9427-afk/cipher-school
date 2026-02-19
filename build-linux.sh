#!/bin/bash
# Cipher Schools Linux Installer Build Script
# Run this script in WSL (Windows Subsystem for Linux) to build .deb packages

set -e

echo "=========================================="
echo "Cipher Schools Linux (.deb) Builder"
echo "=========================================="
echo ""

# Check if running in WSL
if ! grep -qi microsoft /proc/version; then
    echo "⚠️  Warning: This script is designed for WSL (Windows Subsystem for Linux)"
    echo "It may not work properly on native Linux."
    echo ""
fi

# Check Node.js installation
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed"
    echo ""
    echo "To install Node.js in WSL, run:"
    echo "  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -"
    echo "  sudo apt-get install -y nodejs"
    exit 1
fi

echo "✅ Node.js: $(node --version)"
echo "✅ npm: $(npm --version)"
echo ""

# Check if in the correct directory
if [ ! -f "package.json" ]; then
    echo "❌ package.json not found!"
    echo "Please run this script from the project root directory"
    exit 1
fi

echo "📦 Installing dependencies..."
npm install --save-dev electron-builder

echo ""
echo "🔨 Building Linux .deb package..."
npm run build -- -l deb

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ Build Successful!"
    echo "=========================================="
    echo ""
    echo "📦 Output files:"
    ls -lh dist/*.deb 2>/dev/null || echo "No .deb files found"
    ls -lh dist/*.AppImage 2>/dev/null || echo "No AppImage files found"
    echo ""
    echo "Install with:"
    echo "  sudo dpkg -i dist/Cipher-Schools-*.deb"
    echo ""
else
    echo ""
    echo "=========================================="
    echo "❌ Build Failed!"
    echo "=========================================="
    echo ""
    echo "Check the error messages above for details."
    exit 1
fi
