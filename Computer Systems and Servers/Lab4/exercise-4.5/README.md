# Exercise 4.5: Optional Exercises

## Overview
These are advanced exercises that build on concepts from Exercises 4.1-4.4.

## Exercise 1: Combining pidof with kill -HUP

### Objective
Create a one-line command that combines pidof and kill -HUP to restart inetd without looking up the PID separately.

### Background
Normally, restarting inetd requires two steps:
1. Find the PID: `pidof inetd` → returns 1686 (example)
2. Send signal: `kill -HUP 1686`

### Challenge
Create a single command that does both operations automatically.

### Solutions

#### Solution 1: Using Command Substitution with Backticks
```bash
kill -HUP `pidof inetd`
```

#### Solution 2: Using Command Substitution with $()
```bash
kill -HUP $(pidof inetd)
```

#### Solution 3: Using Pipe (won't work directly)
```bash
# This doesn't work (kill expects PID, not stdin):
pidof inetd | kill -HUP      # ✗ WRONG

# But you can use xargs:
pidof inetd | xargs kill -HUP # ✓ CORRECT
```

### How It Works

#### Backticks Method
```bash
`pidof inetd`
```
- Executes command inside backticks
- Replaces with command output
- Result: `kill -HUP 1686`

#### $() Method (Preferred)
```bash
$(pidof inetd)
```
- Modern syntax (more readable)
- Replaces with command output
- Result: `kill -HUP 1686`

#### xargs Method
```bash
pidof inetd | xargs kill -HUP
```
- Pipe output to xargs
- xargs converts stdin to arguments
- Passes to kill command

### Testing
```bash
# Verify inetd before:
ps aux | grep inetd

# Run the combined command:
kill -HUP $(pidof inetd)

# Verify inetd after (PID might change):
ps aux | grep inetd
```

### Error Handling
```bash
# If inetd not running, pidof returns nothing:
kill -HUP $(pidof inetd)      # ✗ Sends signal to PID "" (error)

# Better version with error checking:
inetd_pid=$(pidof inetd)
if [ -n "$inetd_pid" ]; then
    kill -HUP $inetd_pid
else
    echo "inetd not running"
fi
```

---

## Exercise 2: FTP Access for Root User

### Objective
Explore whether root can FTP to the system, and discuss security implications.

### Background
By default, root user is often restricted from FTP access for security reasons.

### Investigation

#### Test FTP as Root
```bash
ftp localhost
# Try to login as root
# Enter root's password
```

Expected result: **Login denied** or **Access restricted**

#### Check FTP Configuration
```bash
# View vsftpd configuration:
cat /etc/vsftpd.conf

# Look for directives:
# - userlist_enable=YES
# - userlist_file=/etc/vsftpd.user_list
```

#### Check User List
```bash
# View forbidden users:
cat /etc/vsftpd.user_list
# Should contain: root
```

#### Examine inetd Configuration
```bash
# Check FTP entry in inetd.conf:
grep ftp /etc/inetd.conf
```

### Answer the Questions

#### Can You FTP as root?
**Answer**: No (by default)

**Reasons**:
1. **Security**: FTP transmits password in plaintext
2. **Root privileges**: Root access is highly sensitive
3. **Attack vector**: Compromised FTP means root compromise
4. **Best practice**: Restrict root access to direct login only
5. **Compliance**: Security policies typically forbid this

#### Configuration Preventing Root FTP
Two possible mechanisms:

**Mechanism 1: userlist_enable in vsftpd.conf**
```
userlist_enable=YES
userlist_file=/etc/vsftpd.user_list
userlist_deny=YES           # Deny users in file
```

**Mechanism 2: PAM (Pluggable Authentication Modules)**
```bash
# Check PAM config:
cat /etc/pam.d/ftp
```

### Is It a Good Idea to Allow Root FTP?

#### Why It's a Bad Idea ✗

1. **Security Risk**
   - FTP passwords transmitted in plaintext
   - Network sniffers can capture credentials
   - Root compromise = entire system compromise

2. **Privilege Escalation**
   - Attacker gains unlimited system access
   - Can modify system files
   - Can install backdoors

3. **Audit Trail**
   - Root FTP harder to track/monitor
   - Difficult to attribute actions to user
   - Compliance violations

4. **Best Practices**
   - Principle of least privilege
   - Separation of duties
   - Defense in depth

5. **Modern Alternatives**
   - Use SFTP with SSH keys
   - Use sudo for privilege escalation
   - Use configuration management tools

#### When/If You Should Allow Root FTP

Scenarios where it might be considered (not recommended):

1. **Isolated Lab Environment**
   - Not connected to network
   - Testing purposes only
   - No production data

2. **Specific Business Requirements**
   - Documented need
   - Additional security controls
   - Monitoring and logging
   - Access controls (IP whitelisting)

3. **Emergency Recovery**
   - System recovery scenario
   - Temporary measure
   - Immediately reverted

### Implementation: Allow Root FTP (if needed)

**Warning**: Only for testing/lab environments!

```bash
# Edit vsftpd configuration:
vi /etc/vsftpd.conf

# Comment out or modify:
#userlist_enable=YES
#userlist_deny=YES
#userlist_file=/etc/vsftpd.user_list

# Restart FTP:
kill -HUP $(pidof inetd)
```

### Best Alternative: Use SFTP Instead

```bash
# SFTP is secure (uses SSH):
sftp root@localhost

# Requires SSH keys (recommended):
ssh-keygen -t rsa -b 4096    # Generate key
ssh-copy-id root@localhost   # Copy public key

# Now SFTP without password prompt
sftp root@localhost
```

---

## Exercise 3: FTP from Windows Host

### Objective
Connect to Slackware FTP from Windows host machine and test file operations.

### Prerequisites
- Windows host on same network as Slackware VM
- FTP enabled on Slackware (Exercise 4.4, Part 1)
- Network connectivity verified (ping works)

### Step 1: Find Slackware IP Address

**On Slackware**:
```bash
ifconfig
# Look for eth0 or en0 (not lo)
# Example: inet 192.168.1.100
```

**On Windows**:
```cmd
ipconfig
# Look for "IPv4 Address"
# Should be on same subnet as Slackware
```

### Step 2: Test Network Connectivity

**From Windows Command Prompt**:
```cmd
ping 192.168.1.100
# Should get replies
```

**From Slackware**:
```bash
ping 192.168.X.X     # Windows IP
# Should get replies
```

### Step 3: Connect to FTP from Windows

#### Method 1: Command Prompt
```cmd
ftp 192.168.1.100
# User: bob
# Password: bob
```

#### Method 2: Windows Explorer
```
\\192.168.1.100
# Windows treats FTP like file share
# Browser may ask for credentials
```

#### Method 3: Graphical FTP Client
- Windows: FileZilla, WinSCP, CoreFTP
- Easier GUI for file operations
- Better progress visualization

### Step 4: Test FTP Operations

**Test these commands**:
```
ftp> ls                    # List files
ftp> cd ..                 # Change directory
ftp> put test.txt          # Upload file
ftp> get test.txt          # Download file
ftp> delete test.txt       # Delete file
ftp> rename old.txt new    # Rename file
ftp> quit                  # Exit
```

### Step 5: Verify on Linux Side

**Check uploaded files**:
```bash
ls -la /home/bob
# Should see files uploaded from Windows
```

### Troubleshooting

#### Can't Connect to FTP
```bash
# On Slackware, verify port open:
nmap localhost | grep ftp

# From Windows, test connectivity:
telnet 192.168.1.100 21
```

#### Firewall Issues
- Windows Firewall may block
- Slackware iptables may block
- Try directly from Slackware first: `ftp localhost`

#### Authentication Fails
- Verify bob user exists: `id bob`
- Check bob password: `passwd bob`
- Verify FTP daemon running: `ps aux | grep ftpd`

---

## Summary of Optional Exercises

| Exercise | Concept | Difficulty |
|----------|---------|-----------|
| 1 | Command substitution, piping, quoting | Intermediate |
| 2 | FTP security, user restrictions | Intermediate |
| 3 | Network troubleshooting, cross-platform | Intermediate |

---

## Files in This Exercise
- `README.md` - This file with optional exercise instructions
