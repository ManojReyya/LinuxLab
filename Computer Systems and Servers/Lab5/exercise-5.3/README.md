# Exercise 5.3: Accessing a Linux Share Using Windows

## Objective
Access Samba shares on the Linux system from a Windows host machine using Windows Explorer and SMB protocol.

## Prerequisites

### On Linux (Slackware)
- Samba installed and configured
- smbd and nmbd running
- Samba user created (Exercise 5.1)
- Configuration file set up (/etc/samba/smb.conf)
- Ports 139 and 445 accessible

### On Windows
- Network connectivity to Linux machine
- Windows Explorer available
- SMB client enabled
- Can see Linux machine on network

## Setup Steps

### Step 1: Prepare Samba Configuration

#### Create config from sample
```bash
sudo cp /etc/samba/smb-sample.conf /etc/samba/smb.conf
# Or:
sudo cp /etc/samba/smb.conf.sample /etc/samba/smb.conf
```

#### Edit /etc/samba/smb.conf
```bash
sudo vi /etc/samba/smb.conf
```

**Key settings to configure**:

```ini
[global]
    workgroup = WORKGROUP          # Match Windows workgroup
    server string = Linux Samba Server
    netbios name = SLACKWARE
    security = user

[homes]
    comment = Home Directories
    browseable = yes               # Make visible to Windows
    writable = yes                 # Allow writing
    path = /home/%S
    valid users = %S
```

#### Check Configuration
```bash
testparm
# Should show no errors
```

### Step 2: Start Samba Services

```bash
# Slackware:
sudo /etc/rc.d/rc.samba start

# Debian/Ubuntu:
sudo service samba start

# Verify:
ps aux | grep -E 'smbd|nmbd'
```

### Step 3: Find Linux IP Address

On Linux:
```bash
ifconfig
# Look for eth0, en0, or similar (not lo)
# Example: inet addr:192.168.1.100

# Or modern systems:
ip addr show
```

Example output:
```
inet 192.168.1.100 netmask 255.255.255.0
```

**Note the IP address**: 192.168.1.100

### Step 4: Connect from Windows

#### Method 1: Windows Explorer (Recommended)

**Step 1: Open Windows Explorer**
- Click on "This PC" or "My Computer"
- Click on "Network" in sidebar

**Step 2: Navigate to Linux Machine**
- If you see "SLACKWARE" listed, double-click it
- If not, use address bar:
  ```
  \\192.168.1.100
  ```

**Step 3: Enter Credentials**
- Username: bob
- Password: bob
- Check "Remember me"

**Step 4: Access Files**
- You should see Bob's home directory
- Can create, edit, delete files

#### Method 2: Net Use Command

**Step 1: Open Command Prompt**
- Press Win + R
- Type: `cmd`

**Step 2: Connect to Share**
```cmd
net use \\192.168.1.100\bob /user:bob bob
net use \\192.168.1.100\bob bob /user:bob    # Alternative
```

**Step 3: Browse Share**
```cmd
# View mounted shares:
net use

# Browse shared directory:
Z:\  (after mapping to Z: drive)
```

**Step 4: Disconnect (optional)**
```cmd
net use \\192.168.1.100\bob /delete
```

#### Method 3: Map Network Drive

**Step 1: Right-click "This PC"**
- Select "Map network drive..."

**Step 2: Enter Details**
- Drive letter: Z (or preferred)
- Folder: `\\192.168.1.100\bob`
- ☑ Reconnect at logon (optional)
- ☐ Connect using different credentials (if needed)
- Click "Finish"

**Step 3: Enter Credentials** (if prompted)
- Username: bob
- Password: bob

**Step 4: Access Drive**
- Drive appears in Windows Explorer as Z:
- Can use like any local drive

## File Operations Testing

### Create Test File
On Windows:
1. Right-click in share
2. New → Text Document
3. Name it: `samba-test.txt`
4. Add some content
5. Save

### Verify on Linux
```bash
ls -la /home/bob/
cat /home/bob/samba-test.txt    # View content
```

### Upload Files
- Drag and drop from Windows to share
- Copy files from local drive
- Create files via Windows applications

### Download Files
- Drag and drop from share to Windows
- Copy to local drive

### File Permissions
After creating on Windows, check on Linux:
```bash
ls -la /home/bob/samba-test.txt
```

Expected:
```
-rw-r--r--  bob  bob  samba-test.txt
```

## Testing Comprehensive Access

### Create Subdirectory
On Windows:
```
Right-click → New → Folder
Name: TestFolder
```

On Linux (verify):
```bash
ls -la /home/bob/TestFolder
```

### Test Different File Types
1. Text file (.txt)
2. Binary file (copy .exe or .bin)
3. Compressed file (.zip)
4. Document (.doc, .pdf)

### Test Permissions
- **Read**: Open and read file
- **Write**: Modify and save file
- **Delete**: Delete files
- **Execute**: (Usually not needed for Windows)

## Troubleshooting

### Can't Find Linux Machine

**Problem**: SLACKWARE not visible in Network

**Solutions**:
1. Wait 1-2 minutes for browsing to update
2. Manually enter IP: `\\192.168.1.100`
3. Check network connectivity:
   ```cmd
   ping 192.168.1.100
   ```
4. Check Samba running:
   ```bash
   ps aux | grep smbd
   ```

### Authentication Failed

**Problem**: "Logon failure: unknown user name or bad password"

**Solutions**:
1. Verify Samba user exists:
   ```bash
   pdbedit -L | grep bob
   ```
2. Create Samba user:
   ```bash
   sudo smbpasswd -a bob
   ```
3. Check correct password (case-sensitive)
4. Verify user is not disabled:
   ```bash
   pdbedit -L -v bob | grep "Account Flags"
   ```

### Access Denied

**Problem**: "Access is denied"

**Solutions**:
1. Check share permissions in smb.conf:
   ```ini
   writable = yes
   valid users = bob
   ```
2. Check directory permissions on Linux:
   ```bash
   ls -ld /home/bob
   # Should be: drwx------ or drwxr-xr-x
   ```
3. Restart Samba:
   ```bash
   sudo /etc/rc.d/rc.samba restart
   ```

### Slow Performance

**Problem**: File transfer is very slow

**Solutions**:
1. Check network speed (1000 Mbps expected)
2. Check CPU usage on Linux (might be bottleneck)
3. Use Ethernet (not WiFi) for better performance
4. Check Samba log files:
   ```bash
   tail -f /var/log/samba/log.smbd
   ```

### Connection Drops

**Problem**: Share disconnects after being idle

**Solutions**:
1. Edit smb.conf to increase timeout:
   ```ini
   [global]
       socket options = TCP_NODELAY IPTOS_LOWDELAY SO_KEEPALIVE
   ```
2. Configure keep-alive on Windows:
   ```cmd
   reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\lanmanworkstation\parameters" /v KeepConn /t REG_DWORD /d 600
   ```

## Samba Configuration Details

### smb.conf Global Section

```ini
[global]
    workgroup = WORKGROUP              # Windows workgroup
    server string = %h server          # Server description
    security = user                    # User-level security
    username map = /etc/samba/smbusers # Map Linux→SMB users
    guest ok = no                      # No guest access
    encrypt passwords = yes
    passdb backend = tdbsam

    socket options = TCP_NODELAY IPTOS_LOWDELAY SO_KEEPALIVE
    
    load printers = no                 # No printer sharing
    
    log file = /var/log/samba/log.%m   # Log file per machine
    max log size = 50                  # Max size in MB
    
    interfaces = 192.168.1.0/24        # Network interface
    bind interfaces only = yes         # Only bind to specified
```

### smb.conf Share Section

```ini
[bob]
    comment = Bob's Home Directory
    path = /home/bob
    browseable = yes
    valid users = bob
    admin users = bob
    writable = yes
    create mask = 0755
    directory mask = 0755
    guest ok = no
```

## Assessment Requirements

### Document in Logbook
1. **Screenshots**:
   - Windows Explorer with Linux share
   - File creation in share
   - File operations (copy, delete, rename)

2. **Verification**:
   - Show created file on Linux side
   - Permissions on created files
   - File content verification

3. **Testing Results**:
   - Successfully connected to share
   - Created files from Windows
   - Modified files from Windows
   - Verified on Linux

---

## Files in This Exercise
- `README.md` - This file with connection and testing instructions
- `setup_samba_share.sh` - Optional script to setup Samba configuration
