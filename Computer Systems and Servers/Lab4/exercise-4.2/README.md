# Exercise 4.2: Exploring Network Processes

## Objective
Use nmap to perform port scanning and identify network services running on the system.

## Background: nmap and Port Scanning

### What is nmap?
**nmap** (Network Mapper) is a network discovery tool that:
- Sends raw IP packets to network hosts
- Identifies open ports and running services
- Detects operating system and service versions
- Useful for understanding system network exposure

### Why Port Scanning?
- Discover which services are running
- Identify security issues (unexpected open ports)
- Network troubleshooting
- System inventory and auditing

## Tasks

### 1. Perform Port Scan on Localhost
```bash
nmap localhost
```

### 2. Alternative Commands
```bash
nmap 127.0.0.1
nmap -sT localhost         # TCP connect scan
nmap -p 1-1024 localhost   # Scan ports 1-1024 only
nmap -p- localhost         # Scan all ports
```

## Common Ports and Services

### Well-Known Ports (0-1023)

| Port | Service | Protocol | Purpose |
|------|---------|----------|---------|
| 20, 21 | FTP | TCP | File Transfer Protocol |
| 22 | SSH | TCP | Secure Shell (remote login) |
| 23 | Telnet | TCP | Remote terminal (unencrypted) |
| 25 | SMTP | TCP | Simple Mail Transfer Protocol |
| 53 | DNS | TCP/UDP | Domain Name System |
| 80 | HTTP | TCP | Hypertext Transfer Protocol (web) |
| 110 | POP3 | TCP | Post Office Protocol (email) |
| 143 | IMAP | TCP | Internet Message Access Protocol |
| 443 | HTTPS | TCP | HTTP Secure (encrypted web) |
| 587 | SMTP | TCP | Submission mail service |
| 993 | IMAPS | TCP | IMAP Secure |
| 995 | POP3S | TCP | POP3 Secure |

### Typical Services on Slackware Lab System

| Port | Service | Status | Notes |
|------|---------|--------|-------|
| 21 | FTP (vsftpd) | Open/Closed | Depends on inetd config |
| 22 | SSH | Often open | Secure remote access |
| 23 | Telnet | Closed by default | Depends on inetd config |
| 25 | SMTP (sendmail) | Open | Email service |
| 110 | POP3 | Open/Closed | Depends on inetd config |

## Expected Output

### Sample nmap Output
```
Starting nmap ( http://insecure.org/nmap/ )
Interesting ports on localhost (127.0.0.1):
(The 1656 ports scanned but not shown below are in state: closed)
PORT     STATE SERVICE
22/tcp   open  ssh
25/tcp   open  smtp
111/tcp  open  rpcbind

Nmap finished at Mon Jan 10 14:30:45 2025 ; 1 host scanned in 2.456 seconds
```

### Understanding Output

| Column | Meaning |
|--------|---------|
| PORT | Port number and protocol (TCP/UDP) |
| STATE | open, closed, or filtered |
| SERVICE | Service name associated with port |

## Tasks to Complete

### 1. Run Port Scan
```bash
nmap localhost > nmap_output.txt
cat nmap_output.txt
```

### 2. Document Open Ports
For each open port identified, document:
- **Port number**
- **Protocol** (TCP or UDP)
- **Service name**
- **Purpose/Description**

### 3. Service Information
Use man pages to find more details:
```bash
man ftp      # FTP daemon info
man telnet   # Telnet service info
man sendmail # SMTP/mail service info
man vsftpd   # VSFTPD (FTP daemon) info
```

## Recording Your Findings

### Format for Your Logbook

#### Open Ports Found:

| Port | Protocol | Service | Purpose |
|------|----------|---------|---------|
| 22/tcp | TCP | SSH | Secure shell for remote administration |
| 25/tcp | TCP | SMTP | Email service (sendmail) |
| 110/tcp | TCP | POP3 | Email retrieval service |
| ... | ... | ... | ... |

#### Service Details:

For each service:
1. **Service**: [Name]
2. **Port**: [Number]
3. **Protocol**: TCP/UDP
4. **Purpose**: [One sentence description]
5. **Configuration File**: [Location]

## Services Specific to This Lab

### Important for Lab 4.4

#### inetd (Internet Service Daemon)
- **Configuration**: `/etc/inetd.conf`
- **Purpose**: Super-server daemon managing services on demand
- **Common services**: FTP, Telnet, POP3
- **Status**: Depends on inetd.conf configuration

#### sendmail
- **Purpose**: SMTP mail server
- **Port**: 25
- **Status**: Usually running by default

#### vsftpd (Very Secure FTP Daemon)
- **Purpose**: Secure FTP server
- **Used by**: inetd to handle FTP connections
- **Configuration**: `/etc/vsftpd.conf`

## Advanced nmap Options

### More Detailed Scanning
```bash
nmap -sV localhost        # Service version detection
nmap -O localhost         # OS detection
nmap -A localhost         # Aggressive scan (all options)
nmap -n localhost         # Skip DNS resolution
nmap -v localhost         # Verbose output
```

### Save Output in Different Formats
```bash
nmap localhost -oN output.txt           # Normal format
nmap localhost -oX output.xml           # XML format
nmap localhost -oG output.grepable      # Grepable format
nmap localhost -oA output               # All formats
```

## Security Implications

### What Open Ports Tell You
- **Open port** = Service listening and accepting connections
- **Closed port** = Service not running or firewall blocking
- **Filtered port** = Firewall blocking probe

### Service Exposure Analysis
- Document expected vs. unexpected services
- Identify unnecessary services (should be disabled)
- Check for outdated/vulnerable services

## Files in This Exercise
- `README.md` - This file with instructions and port reference
- `network_scan.sh` - Optional script to perform scans
