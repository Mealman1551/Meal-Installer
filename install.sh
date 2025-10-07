#!/bin/bash

# Meal Installer v1.0

set -e

INSTALL_DIR="/opt/{app-name}"

echo "Installing {App Name} to $INSTALL_DIR"

sudo mkdir -p "$INSTALL_DIR"
sudo cp -r . "$INSTALL_DIR"
sudo ln -sf "$INSTALL_DIR/{app-name}" /usr/local/bin/{app-name}

echo "{App Name} is installed!"


if [ -f "README.txt" ]; then
    echo ""
    echo "===== README ====="
    cat README.txt
    echo "=================="
else
    echo "README.txt not found."
fi

echo ""
read -n 1 -s -r -p "Press any key to close..."
echo ""

