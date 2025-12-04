# Exercise 4.4: Processes and Networking

## Objective
Configure inetd to enable FTP and Telnet services, then test their functionality. Understand daemon configuration and network service management.

## Prerequisites
- bob user account created (from Lab 3, Exercise 3.2)
- Root access to modify /etc/inetd.conf
- Screenshots required for assessment

## Background

### inetd (Internet Service Daemon)
- **Super-server daemon**: Manages multiple network services
- **Configuration file**: `/etc/inetd.conf`
- **Purpose**: Listen on ports, start services on demand
- **Efficiency**: Only runs services when needed
- **Restart**: After config changes, restart with `kill -HUP <pid>`

### Services in This Exercise

#### FTP (File Transfer Protocol)
- **Port**: 21
- **Daemon**: vsftpd (Very Secure FTP Daemon)
- **Config**: `/etc/vsftpd.conf`
- **Line in inetd.conf**: Uncomment/enable FTP entry

#### Telnet (Remote Terminal)
- **Port**: 23
- **Daemon**: in.telnetd
- **Config**: /etc/inetd.conf entry
- **Warning**: Unencrypted! (Use SSH in real scenarios)

## Part 1: Enable FTP and Telnet

### Step 1: Edit inetd Configuration
```bash
vi /etc/inetd.conf
```

### Step 2: Find FTP and Telnet Lines
Search for lines containing "ftp" and "telnet". They likely look like:
```
#ftp    stream  tcp     nowait  root    /usr/sbin/in.ftpd    in.ftpd
#telnet stream  tcp     nowait  root    /usr/sbin/in.telnetd in.telnetd
```

### Step 3: Uncomment Lines
Remove the "#" at the beginning of FTP and Telnet lines:
```
ftp     stream  tcp     nowait  root    /usr/sbin/in.ftpd    in.ftpd
telnet  stream  tcp     nowait  root    /usr/sbin/in.telnetd in.telnetd
```

### Step 4: Verify No Syntax Errors
```bash
testparm
```
Check output for any errors. If clean, continue.

### Step 5: Restart inetd
Either restart directly or use signal:
```bash
kill -HUP $(pidof inetd)
# or
/etc/rc.d/rc.inetd restart
```

### Step 6: Verify Services Are Running
```bash
nmap localhost
# Should show ports 21 (FTP) and 23 (Telnet) as open
```

## Part 2: Test FTP Connection

### Method 1: FTP from Localhost
```bash
ftp localhost
# Login as: bob
# Password: bob
```

### FTP Commands Reference

| Command | Purpose |
|---------|---------|
| `help` | Show available commands |
| `ls` | List remote directory |
| `cd directory` | Change remote directory |
| `put filename` | Upload file to server |
| `get filename` | Download file from server |
| `delete filename` | Delete file on server |
| `rename oldname newname` | Rename file on server |
| `pwd` | Print working directory (remote) |
| `quit` | Exit FTP |

### FTP Session Example
```bash
ftp> ls
ftp> cd /tmp
ftp> put test.txt
ftp> get test.txt
ftp> delete test.txt
ftp> rename file1 file2
ftp> quit
```

### Verify: Check File on System
```bash
ls -la /home/bob       # Check uploaded files
cd /home/bob
cat uploaded_file      # View uploaded content
```

## Part 3: Test Telnet Connection

### Method 1: Telnet from Localhost
```bash
telnet localhost
# Login as: bob
# Password: bob
```

### Telnet Session Example
```bash
Connected to localhost
Escape character is '^]'
localhost login: bob
Password: bob
Last login: ...
bob@localhost:~$
# You now have a remote shell session
exit    # Logout
```

### Verify: Commands Work
```bash
telnet localhost
bob@localhost:~$ pwd
/home/bob
bob@localhost:~$ ls
bob@localhost:~$ whoami
bob
bob@localhost:~$ exit
```

## Part 4: Disable FTP

### Step 1: Edit inetd Configuration Again
```bash
vi /etc/inetd.conf
```

### Step 2: Comment Out FTP Line
```
#ftp    stream  tcp     nowait  root    /usr/sbin/in.ftpd    in.ftpd
```

Keep telnet enabled:
```
telnet  stream  tcp     nowait  root    /usr/sbin/in.telnetd in.telnetd
```

### Step 3: Restart inetd
```bash
kill -HUP $(pidof inetd)
```

### Step 4: Verify FTP is Disabled
```bash
nmap localhost
# Port 21 should now be closed/filtered
# Port 23 should still be open

# Test FTP connection (should fail):
ftp localhost
# Connection refused error
```

### Step 5: Verify Telnet Still Works
```bash
telnet localhost
# Should connect successfully
```

## Part 5: Understand Security Concepts

### What is SFTP?
**SFTP** (SSH File Transfer Protocol):
- **Security**: Uses SSH encryption (unlike FTP)
- **Port**: 22 (same as SSH)
- **Authentication**: Secured with SSH keys or passwords
- **Data Transfer**: Fully encrypted
- **Real World**: Preferred over FTP
- **Implementation**: Often built into SSH
- **Command**: `sftp username@host`

### Why Telnet is Discouraged

| Aspect | Telnet | SSH |
|--------|--------|-----|
| Encryption | None | Full encryption |
| Password | Sent in plaintext | Encrypted |
| Security | Vulnerable to sniffing | Secure |
| Modern Use | Replaced by SSH | Industry standard |
| Port | 23 | 22 |

**Security Issues with Telnet**:
1. Passwords transmitted in plain text
2. Entire session readable by network sniffers
3. Man-in-the-middle attacks possible
4. No authentication of server identity
5. Compliance/regulatory issues

**Why Use SSH/SFTP Instead**:
- Encryption protects all data
- Public key authentication option
- Server identity verification
- Secure file transfer
- Industry standard
- Better compliance

## Assessment Requirements

### Document in Your Logbook
1. **Screenshots of FTP operations**:
   - FTP login
   - File upload (put command)
   - File download (get command)
   - File deletion (delete command)
   - File rename (rename command)

2. **Screenshots of Telnet operations**:
   - Telnet login
   - Executing commands (pwd, ls, whoami)
   - Logout

3. **Port scanning results**:
   - Before disabling FTP
   - After disabling FTP

4. **Answers to questions**:
   - What is SFTP? How does it work?
   - Why is Telnet discouraged?
   - What are the security advantages of SSH/SFTP?

## Troubleshooting

### FTP/Telnet Not Connecting
```bash
# Check inetd is running:
ps aux | grep inetd

# Check ports are open:
netstat -tuln | grep -E ':21|:23'

# Check configuration:
grep -E '^ftp|^telnet' /etc/inetd.conf

# Test telnet connectivity:
telnet localhost 21
telnet localhost 23
```

### inetd Not Reloading
```bash
# Restart inetd completely:
/etc/rc.d/rc.inetd stop
/etc/rc.d/rc.inetd start

# Or use signal:
kill -HUP $(pidof inetd)
pidof inetd    # Verify still running
```

### Connection Refused
- Check service is enabled in /etc/inetd.conf
- Check inetd has been restarted
- Check firewall isn't blocking port
- Verify service is not running on different port

## vsftpd Configuration

### Important Settings in /etc/vsftpd.conf
```
# FTP can be accessed by local users
local_enable=YES

# FTP uploads are allowed
write_enable=YES

# FTP run as daemon or from inetd
listen=NO           # Run from inetd
listen_port=21      # FTP port

# SSL/TLS security (optional)
ssl_enable=NO       # Use plain FTP for testing
```

### Common FTP Issues
- **500 OOPS error**: Check vsftpd.conf syntax
- **Cannot write files**: Check write_enable=YES
- **Login fails**: Check user account exists
- **Permission denied**: Check directory ownership

## Files in This Exercise
- `README.md` - This file with detailed instructions
- `inetd_config.sh` - Optional script to enable/disable services
- `test_services.sh` - Optional script to test connectivity
