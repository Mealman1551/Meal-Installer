#!/bin/bash

# Meal Uninstaller v1.0

set -e

INSTALL_DIR="/opt/{app-name}"
SYMLINK="/usr/local/bin/{app-name}"

echo "Removing {App Name}..."

if [ -L "$SYMLINK" ]; then
    echo "Removing symlink $SYMLINK"
    sudo rm "$SYMLINK"
else
    echo "No symlink found at $SYMLINK"
fi

if [ -d "$INSTALL_DIR" ]; then
    echo "Removing installation directory $INSTALL_DIR"
    sudo rm -rf "$INSTALL_DIR"
else
    echo "No installation directory found at $INSTALL_DIR"
fi

echo "{App Name} has been removed!"
