#!/bin/bash

# Exercise 5.1: Create Samba User
# Creates a Samba user for file sharing

echo "=== Lab 5 Exercise 5.1: Creating Samba User ==="
echo ""

USERNAME=${1:-bob}
PASSWORD=${2:-bob}

# Verify Linux user exists
echo "Checking if Linux user '$USERNAME' exists..."
id $USERNAME > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: Linux user '$USERNAME' does not exist!"
    echo "Create the Linux user first:"
    echo "  useradd -d /home/$USERNAME $USERNAME"
    echo "  passwd $USERNAME"
    exit 1
fi

echo "✓ Linux user '$USERNAME' exists"
echo ""

# Create Samba user
echo "Creating Samba user '$USERNAME'..."
echo -e "$PASSWORD\n$PASSWORD" | smbpasswd -a -s $USERNAME

if [ $? -eq 0 ]; then
    echo "✓ Samba user '$USERNAME' created successfully"
    echo ""
    echo "Verifying user..."
    pdbedit -L | grep $USERNAME
    echo ""
    echo "User can now access Samba shares"
else
    echo "ERROR: Failed to create Samba user"
    exit 1
fi
