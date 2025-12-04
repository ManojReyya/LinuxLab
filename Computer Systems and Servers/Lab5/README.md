# Lab 5: Samba

## Overview
This lab explores file sharing between Linux and Windows systems using Samba. You will configure Samba, set up shares, and test cross-platform file access.

## Learning Objectives
By completing this lab, you will be able to:
- Start, stop, and restart the Samba daemon
- Create Samba users
- Create a Samba share on Linux accessible from Windows
- Access Linux shares from Windows
- (Optional) Mount Windows shares on Linux
- Understand SMB/CIFS protocol basics
- Troubleshoot sharing issues

## Prerequisites
- Completed: Lab 3 (Linux systems) and Lab 4 (Daemons and processes)
- bob user account created
- Logged in as root on Slackware machine
- Windows host machine on same network
- Network connectivity verified between systems

## Lab Structure

### [Exercise 5.1: Creating a Samba User](exercise-5.1/)
**Duration**: ~10 minutes

Create a Samba user account for file sharing authentication.

**Key Concepts**:
- Samba user database (separate from Linux)
- User creation with smbpasswd
- User verification with pdbedit
- Password management

**Commands**:
```bash
smbpasswd -a bob               # Add Samba user
pdbedit -L                     # List Samba users
pdbedit -L -v bob             # Show user details
```

**Tools**:
- `create_samba_user.sh` - Automated user creation

**Files**:
- `README.md` - Samba user creation instructions
- `create_samba_user.sh` - User creation script

---

### [Exercise 5.2: Samba and Port Scanning](exercise-5.2/)
**Duration**: ~10 minutes

Identify Samba ports and services using port scanning tools.

**Key Concepts**:
- Samba port numbers (137, 138, 139, 445)
- NetBIOS services
- SMB Direct protocol
- Service detection with nmap
- Starting/stopping Samba

**Samba Ports**:
| Port | Protocol | Service |
|------|----------|---------|
| 137 | UDP | NetBIOS Name Service |
| 138 | UDP | NetBIOS Datagram |
| 139 | TCP | NetBIOS Session (Legacy SMB) |
| 445 | TCP | SMB Direct (Modern SMB) |

**Commands**:
```bash
nmap -p 137,138,139,445 localhost    # Samba port scan
/etc/rc.d/rc.samba start             # Start Samba
/etc/rc.d/rc.samba stop              # Stop Samba
ps aux | grep -E 'smbd|nmbd'         # Check running
```

**Tools**:
- `samba_port_scan.sh` - Automated port scanning

**Files**:
- `README.md` - Port reference and scanning instructions
- `samba_port_scan.sh` - Port scanning script

---

### [Exercise 5.3: Accessing a Linux Share Using Windows](exercise-5.3/)
**Duration**: ~20 minutes

Configure Samba shares and access them from a Windows client.

**Key Concepts**:
- Samba configuration file (/etc/samba/smb.conf)
- Share definition and permissions
- Windows Network browsing
- File operations across platforms
- SMB authentication

**Configuration Files**:
```
/etc/samba/smb.conf       # Main configuration
/var/lib/samba/           # Samba database
/var/log/samba/           # Log files
```

**Connection Methods**:
- Windows Explorer: `\\192.168.1.100`
- Map network drive: Z: → \\IP\bob
- net use command: `net use \\IP\bob /user:bob bob`

**File Operations**:
- Create files from Windows
- Upload/download files
- Edit files
- Delete/rename files

**Testing**:
- Create test file from Windows
- Verify on Linux
- Modify from Linux
- View changes from Windows

**Tools**:
- `setup_samba_share.sh` - Configuration setup

**Files**:
- `README.md` - Connection and testing instructions
- `setup_samba_share.sh` - Configuration script

---

### [Exercise 5.4: Accessing a Windows Share from Linux (Optional)](exercise-5.4/)
**Duration**: ~20 minutes (optional)

Mount a Windows file share on the Linux system for access and editing.

**Key Concepts**:
- CIFS (Common Internet File System)
- mount command with CIFS
- Credentials and authentication
- Persistent mounts (/etc/fstab)
- Permission mapping (uid, gid, mode)
- Unmounting shares

**Prerequisites**:
- Windows share created and enabled
- cifs-utils installed on Linux
- Network connectivity

**Mount Methods**:
```bash
# Basic mount:
mount -t cifs //192.168.1.100/share ~/mount_point -o username=user

# With credentials file:
mount -t cifs //192.168.1.100/share ~/mount_point \
  -o credentials=~/.smb_creds

# Persistent (in /etc/fstab):
//192.168.1.100/share  /mnt/win  cifs  credentials=~/.smb_creds  0  0
```

**Testing**:
- Create files on mounted share
- Edit files from Linux
- Verify on Windows
- Check permissions
- Delete files

**Unmounting**:
```bash
umount ~/mount_point           # Unmount
umount -l ~/mount_point        # Lazy unmount
umount -f ~/mount_point        # Force unmount
```

**Tools**:
- `mount_windows_share.sh` - Automated mounting

**Files**:
- `README.md` - Mounting and troubleshooting instructions
- `mount_windows_share.sh` - Mounting script

---

## Quick Start

### 1. Create Samba User
```bash
sudo smbpasswd -a bob
# Enter password: bob
```

### 2. Setup Samba Configuration
```bash
sudo cp /etc/samba/smb.conf-sample /etc/samba/smb.conf
# Edit to enable [homes] section
testparm          # Check syntax
```

### 3. Create Lock Directory
```bash
mkdir -p /usr/local/samba/var/locks
```

### 4. Start Samba
```bash
sudo /etc/rc.d/rc.samba start

# Verify:
ps aux | grep -E 'smbd|nmbd'
nmap -p 139,445 localhost
```

### 5. Connect from Windows
```
\\192.168.1.100     (or \\COMPUTERNAME)
Username: bob
Password: bob
```

---

## Key Concepts

### SMB/CIFS Protocol
- **SMB**: Server Message Block (Microsoft protocol)
- **CIFS**: Common Internet File System (public variant)
- **Modern name**: SMB3 (latest version)
- **Purpose**: File sharing, printer sharing, network browsing

### Samba
- **What**: Free implementation of SMB/CIFS
- **Why**: Enables Linux↔Windows file sharing
- **Components**: smbd (files), nmbd (browsing), swat (web config)
- **Config**: /etc/samba/smb.conf

### User/Group Model

| Component | Linux | Samba |
|-----------|-------|-------|
| **User DB** | /etc/passwd | /var/lib/samba/ |
| **Passwords** | /etc/shadow | passdb.tdb |
| **Users** | System users | Separate users |
| **Groups** | System groups | Mapped to groups |
| **Auth** | PAM-based | SMB-based |

### Port Usage

| Port | Direction | Protocol | Service |
|------|-----------|----------|---------|
| 139 | Incoming | TCP | SMB (legacy) |
| 445 | Incoming | TCP | SMB (modern) |
| 137 | Incoming/Out | UDP | Name service |
| 138 | Incoming/Out | UDP | Datagram |

---

## Command Reference

### Samba User Management
```bash
smbpasswd -a username          # Add Samba user
smbpasswd -x username          # Delete Samba user
smbpasswd -d username          # Disable user
smbpasswd -e username          # Enable user
pdbedit -L                     # List Samba users
pdbedit -L -v username         # Show user details
pdbedit -a -u username         # Add user (TDB backend)
```

### Samba Service Management
```bash
/etc/rc.d/rc.samba start       # Start Samba
/etc/rc.d/rc.samba stop        # Stop Samba
/etc/rc.d/rc.samba restart     # Restart Samba
ps aux | grep -E 'smbd|nmbd'   # Show running daemons
testparm                       # Check config syntax
```

### Samba Configuration
```bash
vi /etc/samba/smb.conf         # Edit configuration
testparm                       # Validate syntax
testparm -v                    # Verbose validation
smbclient -L localhost -U bob  # List shares
```

### Mounting Windows Shares (Linux)
```bash
mkdir ~/winmount               # Create mount point
mount -t cifs //IP/share ~/winmount -o username=user  # Mount
mount | grep cifs              # Show CIFS mounts
umount ~/winmount              # Unmount
```

### Network Discovery
```bash
nmap -p 139,445 localhost      # Find Samba
nmblookup COMPUTERNAME         # Look up computer
smbclient -L //IP -U user      # List shares
```

---

## Troubleshooting Guide

### Samba Won't Start
```bash
# Check for errors:
/etc/rc.d/rc.samba start

# Check logs:
tail -f /var/log/samba/log.smbd

# Check syntax:
testparm

# Fix common issues:
# - Config file syntax error: fix /etc/samba/smb.conf
# - Permission denied: check /var/lib/samba/ permissions
# - Port already in use: check for multiple Samba instances
```

### Can't Connect from Windows
```bash
# On Linux, verify:
ps aux | grep smbd         # Samba running?
nmap -p 139,445 localhost  # Ports open?
testparm                   # Config valid?

# On Windows:
ping 192.168.1.100         # Can ping?
nmap -p 139,445 192.168.1.100  # Can see ports? (if nmap installed)

# Check firewall:
# - Windows Firewall may block SMB
# - Slackware iptables may block SMB
```

### Authentication Failed
```bash
# Verify user exists:
pdbedit -L | grep bob

# Verify user is enabled:
pdbedit -L -v bob | grep "Account Flags"

# Check has non-empty password:
smbpasswd -L bob

# Recreate user:
smbpasswd -x bob        # Delete
smbpasswd -a bob        # Recreate
```

### Slow File Transfer
```bash
# Check network speed:
# - Use Ethernet, not WiFi
# - Check cable connections

# Check CPU usage:
top                     # May be CPU-bound

# Check logs:
tail -f /var/log/samba/log.smbd
```

### Share Access Denied
```bash
# Check share permissions in smb.conf:
# - valid users = bob
# - writable = yes
# - browseable = yes

# Check directory permissions:
ls -ld /home/bob       # Should be writable by bob

# Restart Samba:
/etc/rc.d/rc.samba restart
```

---

## Assessment Requirements

This lab is **assessed**. You must:

1. **Complete exercises 5.1-5.3** (5.4 is optional)
2. **Document in logbook**:
   - Samba user creation steps
   - Port scan results
   - Screenshots of Windows connection
   - File creation and verification
   - File operations demonstrated
3. **Include screenshots**:
   - Windows Explorer showing Linux share
   - Files created and modified
   - Linux verification of created files
4. **Answer assessment questions**:
   - What ports does Samba use?
   - How do you create a Samba user?
   - What are the differences between smbd and nmbd?

---

## Files and Structure

```
Lab5/
├── README.md (this file)
├── exercise-5.1/
│   ├── create_samba_user.sh
│   └── README.md
├── exercise-5.2/
│   ├── samba_port_scan.sh
│   └── README.md
├── exercise-5.3/
│   ├── setup_samba_share.sh
│   └── README.md
└── exercise-5.4/
    ├── mount_windows_share.sh
    └── README.md
```

---

## Next Steps

After completing Lab 5:
- Proceed to [Lab 6: Email under Linux](../Lab6/)
- Understand email protocols (SMTP, POP3, IMAP)
- Email configuration and testing

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
