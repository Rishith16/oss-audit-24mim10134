#!/bin/bash
# Script 1: System Identity Report
# Author: Your Name | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Ayeti Rishith"
SOFTWARE_CHOICE="Python"

# --- System info ---
KERNEL=$(uname -r)
OS_NAME=$(grep "^PRETTY_NAME" sw_vers -productName sw_vers -productVersion | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)
HOSTNAME=$(hostname)
UPTIME=$(uptime p)
DATE=$(date)

# --- Python info  ---
PYTHON_VERSION=$(python3 --version 2>/dev/null)
PYTHON_PATH=$(which python3 2>/dev/null)

# --- Display ---
echo "========================================"
echo "   Open Source Audit — $STUDENT_NAME"
echo "========================================"
echo "Software        : $SOFTWARE_CHOICE"
echo "Date            : $DATE"
echo "----------------------------------------"
echo "System Details"
echo "----------------------------------------"
echo "OS             : $OS_NAME"
echo "Kernel         : $KERNEL"
echo "Hostname       : $HOSTNAME"
echo "User           : $USER_NAME"
echo "Uptime         : $UPTIME"
echo "----------------------------------------"
echo "Python Details"
echo "----------------------------------------"

if [ -z "$PYTHON_VERSION" ]; then
    echo "Python Status   : Not Installed"
else
    echo "Python Version  : $PYTHON_VERSION"
    echo "Python Path     : $PYTHON_PATH"
fi

echo "----------------------------------------"
echo "License Note"
echo "----------------------------------------"
echo "Python is open-source software distributed"
echo "under the Python Software Foundation License."
echo "========================================"
