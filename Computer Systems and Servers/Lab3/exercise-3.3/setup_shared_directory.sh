#!/bin/bash

# Exercise 3.3: Creating a Shared Executable Script
# This script creates a publicly readable and writable directory with a shared script

echo "=== Lab 3 Exercise 3.3: Creating Shared Directory ==="

# Create the /home/ncs directory
echo "Creating /home/ncs directory..."
mkdir -p /home/ncs

# Set permissions to be publicly readable and writable (777)
echo "Setting directory permissions to 777 (rwxrwxrwx)..."
chmod 777 /home/ncs

# Create hello.sh script
echo "Creating hello.sh script..."
cat > /home/ncs/hello.sh << 'EOF'
#!/bin/bash
echo "Hello World"
EOF

# Make the script executable
chmod +x /home/ncs/hello.sh

# Display file information
echo ""
echo "=== Directory and File Information ==="
ls -ld /home/ncs
ls -l /home/ncs/hello.sh

echo ""
echo "=== Directory Setup Complete ==="
echo "Directory: /home/ncs"
echo "Permissions: $(stat -c '%A' /home/ncs) (777)"
echo "Script: hello.sh"
echo "Script Permissions: $(stat -c '%A' /home/ncs/hello.sh)"
