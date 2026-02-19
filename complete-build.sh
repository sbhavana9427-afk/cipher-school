#!/bin/bash
# Complete Linux + Windows Build Script
# Run this after WSL setup is complete

set -e

echo ""
echo "=========================================="
echo "Cipher Schools - Multi-Platform Builder"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Check if in correct directory
if [ ! -f "package.json" ]; then
    echo -e "${RED}ERROR: package.json not found${NC}"
    echo "Please run this script from the project root directory:"
    echo "  cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school"
    exit 1
fi

echo -e "${YELLOW}Step 1: Checking Node.js Installation${NC}"
if ! command -v node &> /dev/null; then
    echo -e "${RED}Node.js not found. Installing...${NC}"
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt-get install -y nodejs
fi

echo -e "${GREEN}✓ Node.js $(node --version)${NC}"
echo ""

echo -e "${YELLOW}Step 2: Installing Dependencies${NC}"
npm install --save-dev electron-builder

echo ""
echo -e "${YELLOW}Step 3: Building Application${NC}"
npm run build

echo ""
echo -e "${YELLOW}Step 4: Building Linux .deb Package${NC}"
npm run build -- -l deb

echo ""
echo "=========================================="
echo -e "${GREEN}✅ Build Complete!${NC}"
echo "=========================================="
echo ""

echo "Output Files:"
if [ -f "dist/Cipher-Schools-1.0.0-x64.deb" ]; then
    echo -e "${GREEN}✓ dist/Cipher-Schools-1.0.0-x64.deb${NC}"
    echo "  Size: $(du -sh dist/Cipher-Schools-1.0.0-x64.deb | cut -f1)"
fi

echo ""
echo "Installation:"
echo "  sudo dpkg -i dist/Cipher-Schools-1.0.0-x64.deb"
echo ""
