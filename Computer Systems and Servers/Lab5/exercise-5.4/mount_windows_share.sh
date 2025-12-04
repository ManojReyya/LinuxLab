#!/bin/bash

# Exercise 5.4: Mount Windows Share on Linux
# Mounts a Windows CIFS share on the Linux system

echo "=== Lab 5 Exercise 5.4: Mounting Windows Share ==="
echo ""

# Variables (customize these)
WINDOWS_IP=${1:-"192.168.1.100"}
WINDOWS_USER=${2:-"bob"}
WINDOWS_PASSWORD=${3:-"bob"}
SHARE_NAME=${4:-"samba-on-windows"}
MOUNT_POINT="${5:-$HOME/winmount}"

echo "Windows IP: $WINDOWS_IP"
echo "Windows User: $WINDOWS_USER"
echo "Share Name: $SHARE_NAME"
echo "Mount Point: $MOUNT_POINT"
echo ""

# Check cifs-utils is installed
command -v mount.cifs > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: cifs-utils not installed!"
    echo "Install with:"
    echo "  sudo apt-get install cifs-utils  (Debian/Ubuntu)"
    echo "  sudo yum install cifs-utils      (CentOS/RHEL)"
    exit 1
fi

# Create mount point if needed
if [ ! -d "$MOUNT_POINT" ]; then
    echo "Creating mount point: $MOUNT_POINT"
    mkdir -p "$MOUNT_POINT"
fi

# Check if already mounted
if mountpoint -q "$MOUNT_POINT" 2>/dev/null; then
    echo "Already mounted at $MOUNT_POINT"
    echo "Unmounting first..."
    sudo umount "$MOUNT_POINT"
fi

# Mount the share
echo "Mounting Windows share..."
sudo mount -t cifs //$WINDOWS_IP/$SHARE_NAME "$MOUNT_POINT" \
    -o username=$WINDOWS_USER,password=$WINDOWS_PASSWORD

if [ $? -eq 0 ]; then
    echo "✓ Share mounted successfully"
    echo ""
    echo "Mount point: $MOUNT_POINT"
    echo "Contents:"
    ls -la "$MOUNT_POINT"
    echo ""
    echo "To unmount:"
    echo "  sudo umount $MOUNT_POINT"
else
    echo "✗ Mount failed"
    exit 1
fi
