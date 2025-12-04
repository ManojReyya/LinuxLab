# Labs 7, 9, and 10 - Extended UNIX and Web Services

## Overview

This document provides an overview of the extended lab series (Labs 7, 9, and 10) covering web servers, network administration, and advanced UNIX tools.

## Lab Series Structure

### Lab 7: Apache HTTP Server and PHP
**Focus**: Web Server Configuration and Web Development

Learn to configure and manage Apache HTTP server, create dynamic web pages with PHP, and use the hosts file for local DNS resolution.

**Duration**: ~1.5 hours
**Difficulty**: Intermediate
**Topics**:
- Apache configuration and management
- HTML file creation and serving
- PHP script execution
- Terminal web browsing (lynx)
- Local hostname mapping
- HTTP authentication (optional)

**Exercises**:
- 7.1: Apache configuration
- 7.2: Apache daemon control
- 7.3: Creating HTML files
- 7.4: Viewing with lynx
- 7.5: PHP execution
- 7.6: Hosts file configuration
- 7.7: Authentication (optional)

---

### Lab 9: Network Traffic Analysis
**Focus**: Network Administration and System Discovery

Use shell scripting to analyze network traffic, discover active hosts, and understand networking fundamentals.

**Duration**: ~1 hour
**Difficulty**: Intermediate
**Topics**:
- Network interface configuration
- IP address extraction using regex
- DNS lookup and resolution
- Routing table management
- Shell script network discovery
- Background process management

**Exercises**:
- 9.1: Host discovery with ping script
- (Additional exercises in full document)

---

### Lab 10: Further UNIX Tools
**Focus**: System Administration and File Management

Master advanced UNIX utilities for user management, file linking, archiving, and compression.

**Duration**: ~1.5 hours
**Difficulty**: Intermediate
**Topics**:
- User information tools (finger, who, w, last)
- Symbolic vs hard links
- File management (diff, find, touch)
- Archiving with tar and cpio
- Compression with gzip and compress
- Backup and restore procedures

**Exercises**:
- 10.1: User and system information
- 10.2: Symbolic and hard links
- 10.3: File compression and backup

---

## Learning Progression

```
Lab 3: Foundations (Users, permissions, scripting)
  ↓
Lab 4: Services (Processes, daemons, networking)
  ↓
Lab 5: File Sharing (Samba, cross-platform)
  ↓
Lab 6: Email (SMTP, POP3, protocols)
  ↓
Lab 7: Web Servers (Apache, PHP, HTTP)
  ↓
Lab 9: Network Admin (Discovery, routing, DNS)
  ↓
Lab 10: System Tools (Links, archives, compression)
```

---

## Key Technologies

### Lab 7
- **Apache**: Open-source HTTP server
- **PHP**: Server-side scripting language
- **HTML**: Markup language for web pages
- **lynx**: Terminal web browser
- **HTTP**: HyperText Transfer Protocol

### Lab 9
- **TCP/IP**: Network protocol suite
- **ifconfig**: Interface configuration
- **ping**: Network host discovery
- **DNS**: Domain Name System
- **Bash**: Shell scripting

### Lab 10
- **Links**: File references and shortcuts
- **tar**: Archive creation
- **gzip/compress**: File compression
- **User tools**: finger, who, w, last
- **Find/diff**: File searching and comparison

---

## Essential Commands Summary

### Lab 7: Apache and PHP

```bash
# Configuration
/etc/httpd/httpd.conf           # Apache config file
/etc/httpd/mod_php.conf         # PHP module config
/srv/httpd/htdocs/              # Default DocumentRoot
/etc/hosts                       # Local DNS

# Control
/etc/rc.d/rc.httpd start        # Start Apache
/etc/rc.d/rc.httpd stop         # Stop Apache
/etc/rc.d/rc.httpd restart      # Restart Apache
ps aux | grep httpd             # Check running

# Web browsing
lynx 127.0.0.1                  # Browse localhost
lynx www.example.com            # Browse via hostname
```

### Lab 9: Network Administration

```bash
# Interface info
ifconfig                        # Show interfaces
ifconfig eth0                   # Show eth0 details
ifconfig | cut -c-10 | tr -d ' '| tr -s '\n'  # List names

# Extract IP
ifconfig eth0 | egrep -o "inet addr:[^ ]*" | grep -o "[0-9.]*"

# DNS
host example.com                # DNS lookup
nslookup example.com            # Query resolver
echo "192.168.0.1 hostname" >> /etc/hosts  # Add hosts entry

# Routing
route                           # Show routing table
route -n                        # Numerical format
route add default gw 192.168.0.1 eth0  # Set gateway

# Discovery
ping host                       # Test connectivity
for ip in 192.168.0.{1..255}; do ping $ip -c 1 &>/dev/null && echo $ip; done
```

### Lab 10: UNIX Tools

```bash
# User info
users                           # List logged-in users
who                            # Who + terminal
w                              # Detailed info
finger username                # User details
id username                    # User IDs
last                           # Login history
lastb                          # Failed logins
uptime                         # System uptime

# Links
ln -s source link              # Create symlink
ln source link                 # Create hardlink
ls -l                          # Show links
ls -i                          # Show inode numbers

# Files
diff file1 file2               # Compare files
find . -name "*.txt"           # Find files
touch file                     # Create/update
df                             # Disk space
du directory                   # Directory size

# Archives
tar -cvf archive.tar files/    # Create tar
tar -tvf archive.tar           # List tar
tar -xvf archive.tar           # Extract tar
cpio -ov < files > archive.cpio # CPIO create
cpio -idv < archive.cpio       # CPIO extract

# Compression
gzip filename                  # Compress
gzip -d filename.gz            # Decompress
compress filename              # Compress
uncompress filename.Z          # Decompress
```

---

## Assessment Structure

All three labs are **assessed** and require:

1. **Complete all core exercises**
   - Lab 7: 7.1-7.6 (7.7 optional)
   - Lab 9: 9.1 (more in full document)
   - Lab 10: 10.1-10.3

2. **Logbook documentation** including:
   - Exercise walkthroughs
   - Command outputs
   - Screenshots of results
   - Answers to questions
   - Explanations of findings

3. **Evidence of understanding**:
   - Screenshots showing successful completion
   - Proper command syntax
   - Clear documentation
   - Citations where appropriate

---

## Time Estimates

| Lab | Exercises | Duration | Difficulty |
|-----|-----------|----------|-----------|
| **Lab 7** | 7.1-7.7 | 1.5 hrs | Intermediate |
| **Lab 9** | 9.1+ | 1 hr | Intermediate |
| **Lab 10** | 10.1-10.3 | 1.5 hrs | Intermediate |
| **Total** | 13 | **4 hours** | - |

*Times include reading, executing, and documenting.*

---

## Troubleshooting Quick Links

- [Lab 7 Troubleshooting](Lab7/README.md#troubleshooting)
- [Lab 9 Troubleshooting](Lab9/README.md#troubleshooting)
- [Lab 10 Troubleshooting](Lab10/README.md#troubleshooting)

---

## File Structure

```
Lab7/
├── README.md
├── exercise-7.1/          # Apache configuration
├── exercise-7.2/          # Apache control
├── exercise-7.3/          # HTML files
├── exercise-7.4/          # Lynx browsing
├── exercise-7.5/          # PHP execution
├── exercise-7.6/          # Hosts file
└── exercise-7.7/          # Authentication (optional)

Lab9/
├── README.md
└── exercise-9.1/          # Network discovery

Lab10/
├── README.md
├── exercise-10.1/         # User information
├── exercise-10.2/         # Links (symlink vs hardlink)
└── exercise-10.3/         # Compression & archiving
```

---

## Key Concepts to Master

### Web Services (Lab 7)
- How Apache reads configuration and serves files
- Difference between localhost and remote access
- How PHP is executed server-side
- DNS resolution for hostnames

### Network Administration (Lab 9)
- Network interface configuration
- IP address formats and ranges
- DNS vs /etc/hosts lookup
- Routing and gateways
- Network host discovery techniques

### System Tools (Lab 10)
- User tracking and login history
- Inode-based vs name-based file references
- Archive vs compression concepts
- Backup and restore procedures

---

## Next Steps After Completion

### Further Learning
- Advanced PHP programming
- Web server security and SSL/TLS
- Advanced networking (VLANs, subnetting)
- Shell script optimization
- System administration certification

### Real-World Applications
- Web hosting administration
- Network management
- System backup procedures
- User account management
- IT infrastructure roles

---

## References

### Lab 7: Apache and PHP
- Apache Documentation: https://httpd.apache.org/docs/
- PHP Manual: https://www.php.net/manual/
- RFC 2616: HTTP/1.1 Specification

### Lab 9: Networking
- RFC 791: Internet Protocol (IP)
- RFC 1918: Private IP Address Space
- IANA IP Address Allocation: https://www.iana.org/

### Lab 10: UNIX Tools
- Linux man pages: man.linux.org
- GNU Tar Manual
- GNU Gzip Manual

---

## Academic Integrity Reminder

When completing these labs:
- ✓ Do your own work and document your learning
- ✓ Screenshot your results to verify completion
- ✓ Cite any external sources used
- ✗ Don't copy others' work or documentation
- ✗ Don't plagiarize command outputs
- ✗ Don't share answers before submission

---

## Getting Help

### Resources
- Individual lab README files
- Man pages: `man command_name`
- Online UNIX/Linux tutorials
- Professor office hours

### How to Ask for Help
1. Read the relevant lab README
2. Check man pages
3. Consult troubleshooting sections
4. Ask specific questions with error messages
5. Show what you've already tried

---

## Summary

These three labs extend your UNIX/Linux skills from fundamental administration (Labs 3-6) into:
- **Web services**: Apache HTTP server and PHP development
- **Network administration**: Host discovery and network configuration
- **System administration**: Advanced file and user management

By completing all exercises and thoroughly documenting your work, you'll have practical experience with tools used by system administrators, web developers, and network engineers in production environments.

**Good luck with your final labs!**

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University  
**Date**: December 2024
