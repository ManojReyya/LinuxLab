# Exercise 5.4: Accessing a Windows Share from Linux (Optional)

## Objective
Mount a Windows file share on the Linux system and test access and editing permissions.

## Prerequisites

### On Windows Host
- Folder created and shared (C:\samba-on-windows)
- Sharing enabled (right-click → Properties → Sharing)
- File/folder permissions set (read/write)
- Firewall allows SMB (ports 137, 138, 139, 445)
- Network accessible from Linux

### On Linux (Slackware)
- `cifs-utils` or `samba-client` installed
- Network connectivity to Windows
- Mount point directory created
- Root or sudo access

## Step 1: Create Windows Share

### On Windows Host

1. **Create folder**:
   - Open C:\ drive
   - Right-click → New → Folder
   - Name it: `samba-on-windows`

2. **Enable sharing**:
   - Right-click folder → Properties
   - Go to Sharing tab
   - Click "Share..."
   - Add user account and set permissions
   - Grant Read/Write access

3. **Set folder permissions**:
   - Go to Security tab
   - Click "Edit"
   - Select your user account
   - Check "Modify", "Read", "Write"
   - Click OK

4. **Note details**:
   - Windows username: (for login)
   - Windows password: (for login)
   - Share name: `samba-on-windows`
   - Computer name: (from System Properties)
   - Computer IP: (from ipconfig)

## Step 2: Verify Network Connectivity

### From Linux to Windows

```bash
# Find Windows IP:
# Go to Windows Command Prompt:
ipconfig
# Note the "IPv4 Address"

# From Linux, ping Windows:
ping 192.168.1.X    # Replace with Windows IP
# Should see replies

# From Windows, ping Linux:
ipconfig            # Get Linux IP from ifconfig
ping 192.168.1.Y    # Replace with Linux IP
```

## Step 3: Install CIFS Utilities

### Check if Installed
```bash
which mount.cifs
# If found, already installed
```

### Install cifs-utils

**Slackware**:
```bash
# Download and install package
# Or build from source
```

**Debian/Ubuntu**:
```bash
sudo apt-get install cifs-utils
```

**CentOS/RHEL**:
```bash
sudo yum install cifs-utils
```

## Step 4: Create Mount Point

```bash
# Create directory:
mkdir ~/winmount

# Or in /mnt:
sudo mkdir /mnt/winmount

# Verify:
ls -ld ~/winmount
```

## Step 5: Mount Windows Share

### Method 1: Using Full Path

```bash
sudo mount -t cifs //192.168.1.X/samba-on-windows ~/winmount -o username=windowsusername
```

**Example**:
```bash
sudo mount -t cifs //192.168.1.100/samba-on-windows ~/winmount -o username=bob
```

**Prompt**:
```
Password for bob@//192.168.1.100/samba-on-windows: (enter Windows password)
```

### Method 2: Using Computer Name

```bash
sudo mount -t cifs //COMPUTERNAME/samba-on-windows ~/winmount -o username=windowsusername
```

### Method 3: With More Options

```bash
sudo mount -t cifs //192.168.1.100/samba-on-windows ~/winmount \
  -o username=bob,password=bob,uid=1000,gid=1000
```

**Warning**: Storing password in command is security risk!

### Method 4: Using Credentials File (More Secure)

```bash
# Create credentials file:
cat > ~/.smb_credentials << EOF
username=bob
password=bob
domain=WORKGROUP
EOF

# Set secure permissions:
chmod 600 ~/.smb_credentials

# Mount using credentials:
sudo mount -t cifs //192.168.1.100/samba-on-windows ~/winmount \
  -o credentials=~/.smb_credentials
```

## Step 6: Verify Mount

```bash
# Check mount:
mount | grep cifs
# or
mount | grep winmount

# List files:
ls -la ~/winmount

# Should see contents of Windows share
```

## Step 7: Test Access and Permissions

### Read Files
```bash
cd ~/winmount
ls -la
cat existing_file.txt    # Read file
```

### Create Files
```bash
cd ~/winmount
touch test_file.txt
echo "Test content" > test_file.txt
```

### Edit Files
```bash
vi existing_file.txt
# Make changes and save
```

### Delete Files
```bash
rm test_file.txt
```

### Create Directories
```bash
mkdir testdir
rmdir testdir
```

## Step 8: Verify on Windows

1. Open C:\samba-on-windows
2. Check for files created from Linux
3. Edit files from Windows
4. Verify modifications visible from Linux

```bash
cat ~/winmount/created_file.txt    # View file created on Windows
```

## Step 9: Unmount Share

### Unmount When Done

```bash
# First, navigate away from mount point:
cd ~

# Unmount:
sudo umount ~/winmount

# Or force unmount (if stuck):
sudo umount -f ~/winmount

# Or lazy unmount (unmount when no longer in use):
sudo umount -l ~/winmount

# Verify unmounted:
mount | grep winmount
# Should show nothing
```

## Persistent Mount (Optional)

### Add to /etc/fstab

```bash
# Edit fstab:
sudo vi /etc/fstab

# Add line:
//192.168.1.100/samba-on-windows  /mnt/winmount  cifs  credentials=/root/.smb_credentials,uid=1000,gid=1000,dir_mode=0755,file_mode=0644  0  0
```

### Automatic Mount at Boot

```bash
# Mount all unmounted filesystems:
sudo mount -a

# Verify:
mount | grep cifs
```

## Troubleshooting

### Mount Fails - "Network Unreachable"

**Problem**: Cannot connect to Windows share

**Solutions**:
```bash
# Test network connectivity:
ping 192.168.1.100

# If ping fails:
# - Check Windows firewall
# - Check Windows sharing enabled
# - Check network cable/WiFi

# Check Samba running on Windows:
# - Windows Admin Tools → Services
# - Look for "Server" service
# - Should be "Running"
```

### Mount Fails - "Authentication Failed"

**Problem**: "CIFS VFS: Couldn't authenticate user"

**Solutions**:
```bash
# Verify credentials:
# - Wrong username
# - Wrong password
# - Wrong domain

# Try with domain:
sudo mount -t cifs //192.168.1.100/samba-on-windows ~/winmount \
  -o username=bob,password=bob,domain=WORKGROUP

# Check Windows user exists and password correct
```

### Mount Fails - "No Such File or Directory"

**Problem**: Mount point doesn't exist

**Solutions**:
```bash
# Create mount point:
mkdir ~/winmount

# Verify:
ls -ld ~/winmount
```

### Permission Denied on Mount

**Problem**: "Permission denied" when trying to read/write

**Solutions**:
```bash
# Mount with user mapping:
sudo mount -t cifs //192.168.1.100/samba-on-windows ~/winmount \
  -o username=bob,uid=1000,gid=1000,dir_mode=0755,file_mode=0644

# Check Windows share permissions
# - Right-click share → Properties
# - Sharing tab → Share Permissions
# - Make sure user has "Change" permission
```

### Share Not Found

**Problem**: "No such file or directory" even though share exists

**Solutions**:
```bash
# Check share name (case-sensitive):
# Windows share: samba-on-windows
# Mount command: //192.168.1.100/samba-on-windows

# Verify share exists from Windows:
net share
# Should list samba-on-windows

# Try from Linux (if smbclient installed):
smbclient -L //192.168.1.100 -U bob
```

## CIFS Mount Options Reference

| Option | Purpose |
|--------|---------|
| `username=bob` | SMB username |
| `password=bob` | SMB password |
| `domain=WORKGROUP` | Windows domain/workgroup |
| `uid=1000` | Map files to UID 1000 (user) |
| `gid=1000` | Map files to GID 1000 (group) |
| `dir_mode=0755` | Directory permission mode |
| `file_mode=0644` | File permission mode |
| `credentials=~/.smb_creds` | Credentials file |
| `ro` | Read-only mount |
| `rw` | Read-write mount (default) |

## Security Considerations

### Credential Storage
- ✗ Never pass password on command line (visible in ps output)
- ✓ Use credentials file with 600 permissions
- ✓ Use SSH key-based auth if possible
- ✓ Restrict mounting to trusted networks

### File Permissions
- Mounted CIFS shares may have different permissions than local filesystems
- Use `uid`, `gid`, `dir_mode`, `file_mode` options to control
- Windows ACLs don't map directly to UNIX permissions

## Files in This Exercise
- `README.md` - This file with mounting and troubleshooting instructions
- `mount_windows_share.sh` - Optional script to automate mounting
