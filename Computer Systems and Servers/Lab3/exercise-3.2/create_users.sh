#!/bin/bash

# Exercise 3.2: Creating New Users
# This script automates the creation of user accounts bob and smith

echo "=== Lab 3 Exercise 3.2: Creating New Users ==="

# Create user bob
echo "Creating user bob..."
useradd -d /home/bob bob
mkdir -p /home/bob
chown bob:bob /home/bob

# Set password for bob (automated - in real scenario, use passwd)
echo "Setting password for bob..."
echo "bob:bob" | chpasswd

# Create user smith
echo "Creating user smith..."
useradd -d /home/smith smith
mkdir -p /home/smith
chown smith:smith /home/smith

# Set password for smith
echo "Setting password for smith..."
echo "smith:smith" | chpasswd

echo ""
echo "=== User Creation Complete ==="
echo "Users created:"
echo "  - bob (password: bob)"
echo "  - smith (password: smith)"
echo ""
echo "To verify, run: id bob && id smith"
