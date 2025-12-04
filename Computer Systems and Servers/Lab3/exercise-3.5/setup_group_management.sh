#!/bin/bash

# Exercise 3.5: Group Management and Shared File Access
# Creates a group and manages group ownership to control access

echo "=== Lab 3 Exercise 3.5: Group Management ==="

# Create the sysadmins group
echo "Creating sysadmins group..."
groupadd sysadmins

# Add bob to sysadmins group
echo "Adding bob to sysadmins group..."
usermod -a -G sysadmins bob

# Add smith to sysadmins group
echo "Adding smith to sysadmins group..."
usermod -a -G sysadmins smith

# Change group owner of /home/ncs to sysadmins
echo "Changing group owner of /home/ncs to sysadmins..."
chgrp sysadmins /home/ncs

# Change group owner of hello.sh to sysadmins
echo "Changing group owner of hello.sh to sysadmins..."
chgrp sysadmins /home/ncs/hello.sh

# Change group owner of bob.sh to sysadmins
if [ -f /home/ncs/bob.sh ]; then
    echo "Changing group owner of bob.sh to sysadmins..."
    chgrp sysadmins /home/ncs/bob.sh
fi

# Set group permissions to allow group members to execute
# 755: rwxr-xr-x (owner can do all, group can read/execute, others can read/execute)
chmod 755 /home/ncs/hello.sh
chmod 755 /home/ncs/bob.sh

# Optional: Set group write permissions on directory to allow group members to create files
# 775: rwxrwxr-x (owner and group can do all, others can only read/execute)
chmod 775 /home/ncs

echo ""
echo "=== Group Management Complete ==="
echo "Group created: sysadmins"
echo "Members: bob, smith"
echo ""
echo "File ownership changed:"
ls -ld /home/ncs
ls -l /home/ncs/hello.sh
ls -l /home/ncs/bob.sh 2>/dev/null || echo "bob.sh not found"
echo ""
echo "Both bob and smith should now be able to execute both scripts."
