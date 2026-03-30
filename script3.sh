#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Ayeti Rishith | Course: Open Source Software

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "----------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done

echo "----------------------------------------"
echo "Python Configuration Audit"
echo "----------------------------------------"


PY_CONFIGS=(
    "/etc/python3"
    "$HOME/.config/python"
    "$HOME/.local/lib/python3"
)

FOUND=false

for CONFIG in "${PY_CONFIGS[@]}"; do
    if [ -d "$CONFIG" ]; then
        PERMS=$(ls -ld "$CONFIG" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$CONFIG" 2>/dev/null | cut -f1)
        echo "$CONFIG => Permissions: $PERMS | Size: $SIZE"
        FOUND=true
    fi
done


if [ "$FOUND" = false ]; then
    echo "No standard Python configuration directory found on this system."
fi