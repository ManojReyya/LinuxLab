# Exercise 5.1: Creating a Samba User

## Objective
Create a Samba user account for file sharing between Linux and Windows systems.

## Background

### Samba User System
- **Separate from Linux users**: Samba has its own user database
- **Requirement**: User must exist as Linux user first
- **Password**: Can be different from Linux password
- **Configuration**: Stored in Samba database (usually /var/lib/samba/)

### Prerequisites for Creating Samba User
1. **Linux user must exist**: User account on the Linux system
2. **Non-empty password**: Linux user must have a password set
3. **Samba installed**: Samba package must be installed

## Task: Create Samba User bob

### Prerequisites Check
First, verify bob user exists on the system:

```bash
id bob
# Output should show bob's UID and groups

# Or:
finger bob
# Should show bob's details
```

If bob doesn't exist, refer to Lab 3, Exercise 3.2 to create the user.

### Create Samba User

#### Method 1: Interactive smbpasswd
```bash
smbpasswd -a bob
```

**Then you will be prompted**:
```
New SMB password: bob
Retype new SMB password: bob
Password changed for user bob
```

**Example full session**:
```bash
# As root
root# smbpasswd -a bob
New SMB password:bob
Retype new SMB password:bob
Added user bob.
```

#### Method 2: Non-interactive (scripted)
```bash
echo -e "bob\nbob" | smbpasswd -a -s bob
```

This pipes the password twice to smbpasswd.

### Verification

#### Check Samba User Creation
```bash
# List Samba users:
pdbedit -L
# Output shows: bob:1000:Bob Comment

# Show user details:
pdbedit -L -v bob
# Shows detailed Samba user information
```

#### Verify with smbclient
```bash
# List local share:
smbclient -L localhost -U bob
# Should list available shares
```

### Understanding Samba Configuration

#### Samba Database Location
```bash
# Samba user database is stored in:
/var/lib/samba/private/

# Contains:
# - passdb.tdb (password database)
# - secrets.tdb (secrets)
```

#### smbpasswd Command Options
| Option | Purpose |
|--------|---------|
| `-a` | Add new user |
| `-d` | Disable user |
| `-e` | Enable user |
| `-x` | Delete user |
| `-r host` | Add machine account |
| `-s` | Read password from stdin |
| `-L` | Use TDB (default) |

#### pdbedit Command Options
| Option | Purpose |
|--------|---------|
| `-L` | List users |
| `-L -v` | List users with verbose info |
| `-a` | Add user |
| `-x` | Delete user |
| `-w` | Import from Windows NT registry |

## Expected Output

### After Running smbpasswd
```
Added user bob.
```

### Running pdbedit -L
```
bob:1000:Bob
```

### Running pdbedit -L -v
```
Unix username:        bob
NT username:          bob
Account Flags:        [U          ]
User SID:             S-1-5-21-...
Primary Group SID:    S-1-5-21-...
Full Name:            Bob
Home Directory:       \\SLACKWARE\bob
HomeDir Drive:        
Logon Script:
Profile Path:         \\SLACKWARE\bob\profile
Account desc:         
Workstations:
Munged dial:
Logon time:           0
Logoff time:          Sun, 06 Feb 2011 21:48:49 GMT
Kickoff time:         Sun, 06 Feb 2011 21:48:49 GMT
Password last set:    Mon, 04 Jan 2021 14:30:45 GMT
Password can change:  Mon, 04 Jan 2021 14:30:45 GMT
Password must change: Sun, 06 Feb 2011 21:48:49 GMT
Last bad password   : 0
Bad password count  : 0
Logon hours         : FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
```

## Security Considerations

### Samba Password Management
- ✓ Use strong passwords
- ✓ Different from Linux password is okay
- ✓ Update periodically
- ✗ Don't share passwords
- ✗ Don't use simple passwords

### User Account Types
| Type | Purpose |
|------|---------|
| **User Account** | Human user accessing shares |
| **Machine Account** | Computer accessing shares (added with -r) |
| **Domain Account** | For domain-joined systems |

## Scripting Samba User Creation

### Automated Creation Script
```bash
#!/bin/bash
# Create Samba user non-interactively

USERNAME=$1
PASSWORD=$2

if [ $# -lt 2 ]; then
    echo "Usage: $0 username password"
    exit 1
fi

# Check user exists
id $USERNAME > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "Error: Linux user $USERNAME does not exist"
    exit 1
fi

# Add to Samba
echo -e "$PASSWORD\n$PASSWORD" | smbpasswd -a -s $USERNAME

echo "Samba user $USERNAME created successfully"
```

Usage:
```bash
chmod +x create_samba_user.sh
./create_samba_user.sh bob bob
```

## Troubleshooting

### User Doesn't Exist
```
Failed to add entry for user bob.
```

**Solution**: Create Linux user first
```bash
useradd -d /home/bob bob
passwd bob
```

### smbpasswd Command Not Found
```
smbpasswd: command not found
```

**Solutions**:
1. Samba not installed: `apt-get install samba` (or yum/pacman)
2. Not in PATH: Use full path `/usr/bin/smbpasswd`

### Permission Denied
```
Failed to modify password entry for user bob
```

**Solution**: Must run as root
```bash
sudo smbpasswd -a bob
```

### TDB File Issues
```
Failed to open TDB file
```

**Solution**: Check permissions and Samba service
```bash
# Check Samba is running:
ps aux | grep smbd

# Start Samba:
/etc/rc.d/rc.samba start    # Slackware
service smbd start          # Debian/Ubuntu
systemctl start smb         # CentOS/RHEL
```

## Files in This Exercise
- `README.md` - This file with Samba user creation instructions
- `create_samba_user.sh` - Optional automated user creation script
