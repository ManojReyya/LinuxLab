#!/bin/bash

# Exercise 5.3: Setup Samba Share
# Configures Samba for file sharing between Linux and Windows

echo "=== Lab 5 Exercise 5.3: Setting Up Samba Share ==="
echo ""

# Backup existing config
if [ -f /etc/samba/smb.conf ]; then
    echo "Backing up existing smb.conf..."
    sudo cp /etc/samba/smb.conf /etc/samba/smb.conf.backup
fi

# Create smb.conf from sample
echo "Creating smb.conf from sample..."
if [ -f /etc/samba/smb-sample.conf ]; then
    sudo cp /etc/samba/smb-sample.conf /etc/samba/smb.conf
elif [ -f /etc/samba/smb.conf.sample ]; then
    sudo cp /etc/samba/smb.conf.sample /etc/samba/smb.conf
fi

echo "Updating Samba configuration..."

# Get workgroup from Windows (if running)
WORKGROUP="WORKGROUP"  # Default

# Update smb.conf key settings
sudo sed -i "s/^;*workgroup = .*/workgroup = $WORKGROUP/" /etc/samba/smb.conf
sudo sed -i "s/^;*security = .*/security = user/" /etc/samba/smb.conf
sudo sed -i "s/;*browse/browse/" /etc/samba/smb.conf

# Add [homes] section if not present
if ! grep -q "^\[homes\]" /etc/samba/smb.conf; then
    echo "" >> /tmp/homes_section.txt
    echo "[homes]" >> /tmp/homes_section.txt
    echo "    comment = Home Directories" >> /tmp/homes_section.txt
    echo "    browseable = yes" >> /tmp/homes_section.txt
    echo "    writable = yes" >> /tmp/homes_section.txt
    sudo cat /tmp/homes_section.txt >> /etc/samba/smb.conf
    rm /tmp/homes_section.txt
fi

# Check configuration syntax
echo ""
echo "Checking Samba configuration syntax..."
testparm

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Configuration file: /etc/samba/smb.conf"
echo ""
echo "To start Samba:"
echo "  sudo /etc/rc.d/rc.samba start"
echo ""
echo "To verify Samba is running:"
echo "  ps aux | grep -E 'smbd|nmbd'"
echo ""
echo "To connect from Windows:"
echo "  \\\\IP_ADDRESS or \\\\COMPUTERNAME"
echo ""
