# Lab 4: Daemons and Processes

## Overview
This lab explores process management, daemon configuration, and network services. You will learn to identify running processes, understand UNIX signals, and configure internet services using inetd.

## Learning Objectives
By completing this lab, you will be able to:
- State the differences between daemons and processes
- Describe the purpose of the inetd super-server daemon
- Identify the directory where daemons and processes are located
- Start, stop, and restart daemons and processes
- Modify daemon behavior through editing configuration files
- Find the process ID number for particular daemons/processes
- List all active daemons and processes on the system

## Prerequisites
- Completed: Lab 3 (Linux systems and shell scripting)
- bob user account created
- Logged in as root on Slackware machine
- Completed: Linux Tutorials (Further file handling, Redirection and Wildcards, filename conventions, getting help)

## Lab Structure

### [Exercise 4.1: Exploring Currently Running Processes](exercise-4.1/)
**Duration**: ~15 minutes

Use process monitoring tools (ps, top) to identify and document the system's running processes, focusing on the most CPU-intensive ones.

**Key Concepts**:
- Process listing with ps
- Interactive monitoring with top
- Process ID (PID) identification
- CPU and memory usage metrics
- Process state understanding

**Commands**:
```bash
ps aux                           # List all processes
ps aux --sort=-%cpu             # Sort by CPU usage
top                             # Interactive monitoring
ps aux | wc -l                  # Count processes
```

**Tools**:
- `process_snapshot.sh` - Automated snapshot script

**Files**:
- `README.md` - Detailed commands and process reference
- `process_snapshot.sh` - Script to capture process info

---

### [Exercise 4.2: Exploring Network Processes](exercise-4.2/)
**Duration**: ~15 minutes

Use nmap to perform port scanning and identify which network services are listening and accepting connections.

**Key Concepts**:
- Port scanning with nmap
- Service identification
- Common port numbers
- Service daemon configuration
- Network exposure analysis

**Commands**:
```bash
nmap localhost                  # Basic port scan
nmap -sV localhost             # Service version detection
nmap -p 21,22,23,25 localhost  # Scan specific ports
netstat -tuln                  # Show listening ports
```

**Common Services**:
- FTP (21), SSH (22), Telnet (23), SMTP (25), POP3 (110)

**Tools**:
- `network_scan.sh` - Automated network scanning

**Files**:
- `README.md` - Port reference and scanning instructions
- `network_scan.sh` - Script to perform scans

---

### [Exercise 4.3: Exploring UNIX Signals](exercise-4.3/)
**Duration**: ~20 minutes

Understand UNIX signals and their purposes. Create a reference table documenting important signals (1-9 and 5 additional from 10-31).

**Key Concepts**:
- Signal types and purposes
- Signal handling by processes
- kill command with signals
- Daemon signal management
- SIGKILL vs SIGTERM

**Important Signals**:
| Signal | Name | Purpose |
|--------|------|---------|
| 1 | SIGHUP | Hangup / reload config |
| 2 | SIGINT | Interrupt (Ctrl+C) |
| 9 | SIGKILL | Force kill (uncatchable) |
| 15 | SIGTERM | Graceful termination |

**Commands**:
```bash
kill -l                         # List all signals
kill -1 PID                    # SIGHUP
kill -9 PID                    # SIGKILL
kill -HUP $(pidof inetd)       # Restart inetd
```

**Tools**:
- `signal_reference.sh` - Display system signals

**Files**:
- `README.md` - Signal reference and explanations
- `signal_reference.sh` - Script to list signals

---

### [Exercise 4.4: Processes and Networking](exercise-4.4/)
**Duration**: ~30 minutes

Configure inetd to enable FTP and Telnet services, test their functionality, and understand security implications. Explore SFTP/SSH as secure alternatives.

**Key Concepts**:
- inetd configuration (/etc/inetd.conf)
- FTP and Telnet services
- Service enabling/disabling
- Connection testing (localhost and cross-network)
- SSH/SFTP security advantages
- vsftpd configuration

**Configuration Steps**:
1. Edit `/etc/inetd.conf`
2. Uncomment FTP and Telnet lines
3. Restart inetd: `kill -HUP $(pidof inetd)`
4. Test with: `ftp localhost`, `telnet localhost`
5. Disable FTP, verify changes

**inetd.conf Format**:
```
service_name  socket_type  proto  wait_flag  user  server_program
ftp           stream       tcp    nowait     root  /usr/sbin/in.ftpd
telnet        stream       tcp    nowait     root  /usr/sbin/in.telnetd
```

**Testing**:
- FTP operations: upload, download, delete, rename
- Telnet commands: pwd, ls, whoami
- Port scanning: nmap to verify open/closed

**Tools**:
- `test_services.sh` - Automated service testing

**Important Notes**:
- ✓ Use SSH/SFTP for real systems (encrypted)
- ✗ Telnet transmits passwords in plaintext (discouraged)
- Screenshots required for assessment

**Files**:
- `README.md` - Detailed inetd configuration and testing
- `test_services.sh` - Script to test services

---

### [Exercise 4.5: Optional Exercises](exercise-4.5/)
**Duration**: ~20 minutes (optional)

Three advanced exercises covering command combinations, security restrictions, and cross-platform connectivity.

**Exercise 1: Combining pidof with kill -HUP**
- Single command to restart inetd
- Command substitution methods
- Backticks vs $() syntax
- Piping with xargs

```bash
kill -HUP $(pidof inetd)        # Combined command
```

**Exercise 2: FTP Access for root**
- Can root FTP?
- Security implications
- Configuration files (vsftpd.conf, userlist)
- Why it's a bad idea
- SFTP alternative

**Exercise 3: FTP from Windows Host**
- Cross-platform file transfer
- Network connectivity
- Windows FTP clients
- Troubleshooting connection issues

**Files**:
- `README.md` - Optional exercise instructions and answers

---

## Quick Start

### 1. Review Process Management
```bash
# Count processes:
ps aux | wc -l

# View top CPU consumers:
ps aux --sort=-%cpu | head -11

# Interactive monitoring:
top
```

### 2. Explore Network Services
```bash
# Scan for open ports:
nmap localhost

# Check specific ports:
nmap -p 21,22,23,25,110 localhost
```

### 3. Understand Signals
```bash
# List all signals:
kill -l

# Documentation:
man 7 signal
```

### 4. Configure inetd Services
```bash
# Edit configuration:
sudo vi /etc/inetd.conf

# Uncomment FTP and Telnet lines

# Verify configuration:
testparm

# Restart service:
sudo kill -HUP $(pidof inetd)

# Test connections:
ftp localhost
telnet localhost
```

---

## Key Concepts

### Daemon vs Process

| Aspect | Daemon | Process |
|--------|--------|---------|
| **Definition** | Long-running background service | Running instance of program |
| **User** | Typically system/root | Any user |
| **Lifetime** | Entire system uptime | Until completion |
| **Parent** | Often inetd or init | User shell or parent process |
| **Example** | sendmail, sshd, inetd | bash shell, vim, top |

### inetd Super-Server
- **Purpose**: Manage multiple network services
- **Benefit**: Only runs services when needed (resource efficient)
- **Config**: `/etc/inetd.conf`
- **Restart**: `kill -HUP <inetd_pid>`
- **Services**: FTP, Telnet, POP3, SMTP, etc.

### Process Locations
```bash
/proc              # Kernel process info
/etc/init.d/       # Service startup scripts
/etc/rc.d/         # System runlevel scripts
/usr/sbin/         # System daemons
/etc/inetd.conf    # inetd configuration
/etc/vsftpd.conf   # FTP daemon config
```

### Signal Handling

**Graceful vs Forced Termination**:
```bash
kill -TERM PID     # SIGTERM (15) - graceful
kill -KILL PID     # SIGKILL (9) - forced
```

**Use SIGTERM first, SIGKILL only if necessary**

### SSH/SFTP Security Advantages
- ✓ All data encrypted (SSH)
- ✓ Passwords not transmitted in plaintext
- ✓ Public key authentication available
- ✓ Server identity verification
- ✓ Industry standard

---

## Command Reference

### Process Management
```bash
ps                      # List your processes
ps aux                  # List all processes
ps aux --sort=-%cpu     # Sort by CPU usage
ps aux --sort=-%mem     # Sort by memory usage
top                     # Interactive process monitor
top -b -n 1            # Non-interactive snapshot
pstree                  # Process tree/hierarchy
kill -9 PID            # Force kill process
kill -HUP PID          # Send HUP signal (reload)
pidof processname       # Find process ID
```

### Network Analysis
```bash
nmap localhost          # Port scan localhost
nmap -sV localhost      # Service detection
nmap -p PORT localhost  # Scan specific port
netstat -tuln          # Show listening ports
netstat -tan           # Show TCP connections
ss -tuln               # Modern netstat alternative
```

### Signal Management
```bash
kill -l                # List all signals
kill -1 PID            # SIGHUP
kill -2 PID            # SIGINT
kill -9 PID            # SIGKILL
kill -15 PID           # SIGTERM
kill -HUP $(pidof name) # Combined command
```

### Service Configuration
```bash
vi /etc/inetd.conf     # Edit inetd config
testparm              # Check syntax
kill -HUP $(pidof inetd)  # Restart inetd
/etc/rc.d/rc.inetd restart # Full restart
ftp localhost         # Test FTP
telnet localhost      # Test Telnet
nmap localhost        # Verify ports
```

---

## Assessment Requirements

This lab is **assessed**. You must:

1. **Complete all exercises** (4.1-4.4 required, 4.5 optional)
2. **Document in your logbook**:
   - Process information from 4.1
   - Port scanning results from 4.2
   - Signal reference table from 4.3
   - Screenshots from 4.4 (FTP, Telnet operations)
3. **Answer all questions**
4. **Include screenshots** of key steps
5. **Explain security concepts** (especially Telnet vs SSH)

---

## Troubleshooting

### Services Not Starting
```bash
# Check inetd is running:
ps aux | grep inetd

# Check configuration:
grep -E '^ftp|^telnet' /etc/inetd.conf

# Verify syntax:
testparm

# Restart inetd:
kill -HUP $(pidof inetd)
```

### Connection Refused
```bash
# Verify port is open:
nmap localhost | grep 21
nmap localhost | grep 23

# Check service in inetd:
grep -E '^ftp|^telnet' /etc/inetd.conf

# Restart service:
kill -HUP $(pidof inetd)
```

### Can't Find Process
```bash
# Find by name:
pidof processname
ps aux | grep processname

# Check if running:
top

# List all processes:
ps aux | less
```

---

## Files and Structure

```
Lab4/
├── README.md (this file)
├── exercise-4.1/
│   ├── process_snapshot.sh
│   └── README.md
├── exercise-4.2/
│   ├── network_scan.sh
│   └── README.md
├── exercise-4.3/
│   ├── signal_reference.sh
│   └── README.md
├── exercise-4.4/
│   ├── test_services.sh
│   └── README.md
└── exercise-4.5/
    └── README.md
```

---

## Next Steps

After completing Lab 4:
- Proceed to [Lab 5: Samba](../Lab5/)
- Understand file sharing concepts
- Network protocol fundamentals

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
