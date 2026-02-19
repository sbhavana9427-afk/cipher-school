#!/bin/bash
# WSL Setup Verification Script
# Run this to verify WSL is properly configured for building

echo "=========================================="
echo "WSL Linux Build Setup Checker"
echo "=========================================="
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_command() {
    if command -v $1 &> /dev/null; then
        echo -e "${GREEN}✓${NC} $1: $(which $1)"
        return 0
    else
        echo -e "${RED}✗${NC} $1: NOT FOUND"
        return 1
    fi
}

echo "Checking prerequisites..."
echo ""

# Check WSL
echo "System Information:"
if grep -qi microsoft /proc/version; then
    echo -e "${GREEN}✓${NC} Running in WSL"
else
    echo -e "${YELLOW}⚠${NC} Not running in WSL (but may still work)"
fi
echo ""

# Check Node.js
echo "Required Tools:"
node_ok=$(check_command node)
npm_ok=$(check_command npm)
echo ""

# Check optional tools
echo "Optional Tools:"
check_command build-essential || echo -e "${YELLOW}  Install with: sudo apt-get install -y build-essential${NC}"
check_command git || echo -e "${YELLOW}  Install with: sudo apt-get install -y git${NC}"
echo ""

# Summary
if [ "$node_ok" -eq 0 ] && [ "$npm_ok" -eq 0 ]; then
    echo -e "${GREEN}=========================================="
    echo "✓ All prerequisites installed!"
    echo "=========================================${NC}"
    echo ""
    echo "You can now build the Linux package:"
    echo "  cd /mnt/c/Users/sbhav/OneDrive/Desktop/cipher\ school"
    echo "  ./build-linux.sh"
else
    echo -e "${RED}=========================================="
    echo "✗ Missing prerequisites"
    echo "=========================================${NC}"
    echo ""
    echo "Install Node.js:"
    echo "  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -"
    echo "  sudo apt-get install -y nodejs"
    echo ""
    echo "Then verify again:"
    echo "  bash verify-wsl-setup.sh"
fi
