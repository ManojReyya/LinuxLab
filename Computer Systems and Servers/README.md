# Computer Systems and Servers - Lab Series

## Module Information
- **Module Code**: MOD002712
- **Module Title**: Linux Systems and Shell Scripting
- **Institution**: Anglia Ruskin University
- **Labs**: 3, 4, 5, and 6

## Overview

This comprehensive lab series covers fundamental Linux system administration, shell scripting, and network services. You will progress from basic file permissions and user management through advanced topics including daemon configuration, file sharing, and email systems.

### What You'll Learn

By completing all four labs, you will gain hands-on experience with:
- **User and group management**
- **File permissions and security**
- **Shell scripting and automation**
- **Process and daemon management**
- **Network service configuration**
- **File sharing (Samba/SMB)**
- **Email protocols and systems**
- **Network administration**
- **System security best practices**

---

## Lab Structure

### [Lab 3: Linux Systems and Shell Scripting](Lab3/)
**Difficulty**: Beginner  
**Duration**: ~1.5 hours

Learn fundamental Linux system administration including user creation, file permissions, and shell scripting.

**Topics**:
- Creating and executing bash scripts
- File permissions (chmod, chown)
- User and group management
- Permission models and security implications
- Directory and file ownership

**Exercises**: 5 (all required)
- 3.1: Creating executable bash scripts
- 3.2: Creating new users
- 3.3: Creating shared executable scripts
- 3.4: Multi-user file access
- 3.5: Group management (optional features)

**Key Skills**:
- ✓ Create and execute scripts
- ✓ Manage users and groups
- ✓ Understand permission models
- ✓ Security implications of permissions

---

### [Lab 4: Daemons and Processes](Lab4/)
**Difficulty**: Intermediate  
**Duration**: ~2 hours

Understand process management, daemon configuration, and network services.

**Topics**:
- Process listing and monitoring (ps, top)
- Port scanning and service identification (nmap)
- UNIX signals and process control
- inetd super-server daemon configuration
- FTP and Telnet service setup
- Network service management

**Exercises**: 5 (4 required, 1 optional)
- 4.1: Process exploration
- 4.2: Network port scanning
- 4.3: UNIX signals reference
- 4.4: Daemon configuration (FTP/Telnet)
- 4.5: Advanced exercises (optional)

**Key Skills**:
- ✓ Monitor and manage processes
- ✓ Identify network services
- ✓ Control processes with signals
- ✓ Configure internet services
- ✓ Understand security protocols

---

### [Lab 5: Samba](Lab5/)
**Difficulty**: Intermediate  
**Duration**: ~1.5 hours

Set up file sharing between Linux and Windows systems using Samba/SMB protocol.

**Topics**:
- Samba user management
- SMB/CIFS protocol
- Share configuration
- Cross-platform file access
- Permission mapping
- Windows integration
- Linux-Windows interoperability

**Exercises**: 4 (3 required, 1 optional)
- 5.1: Creating Samba users
- 5.2: Samba port scanning
- 5.3: Accessing Linux shares from Windows
- 5.4: Mounting Windows shares on Linux (optional)

**Key Skills**:
- ✓ Create and manage Samba users
- ✓ Configure file sharing
- ✓ Access shares from Windows
- ✓ Mount network shares on Linux
- ✓ Understand SMB/CIFS protocol

---

### [Lab 6: Email under Linux](Lab6/)
**Difficulty**: Intermediate  
**Duration**: ~2 hours

Learn email systems, protocols, and security using command-line utilities and direct protocol interaction.

**Topics**:
- Email sending (SMTP) and receiving (POP3)
- Mail utility usage
- Direct protocol interaction (telnet)
- sendmail daemon configuration
- Email security concepts
- IMAP and PGP (optional)

**Exercises**: 4 (3 required, 1 optional)
- 6.1: Sending email
- 6.2: Reading email
- 6.3: Protocol exploration (SMTP/POP3)
- 6.4: Advanced concepts (optional)

**Key Skills**:
- ✓ Send and receive email
- ✓ Understand SMTP and POP3 protocols
- ✓ Direct protocol interaction
- ✓ Email daemon management
- ✓ Email security concepts

---

## Lab Progression Path

```
Lab 3: Foundations
  ↓
  User/Group Management
  File Permissions
  Shell Scripting
  ↓
Lab 4: Services & Processes
  ↓
  Process Management
  Daemon Configuration
  Network Services
  ↓
Lab 5: File Sharing
  ↓
  Cross-Platform Integration
  Network Protocols
  ↓
Lab 6: Email Systems
  ↓
  Application Protocols
  Email Management
```

---

## Quick Reference: Essential Commands

### User Management
```bash
useradd -d /home/user user     # Create user
passwd user                     # Set password
su user                         # Switch user
id user                         # Show user info
userdel user                    # Delete user
usermod -a -G group user        # Add to group
groupadd group                  # Create group
```

### File Permissions
```bash
chmod 755 file                  # Set permissions
chown owner file                # Change owner
chgrp group file                # Change group
ls -l file                      # Show permissions
stat file                       # Detailed info
```

### Process Management
```bash
ps aux                          # List processes
ps aux --sort=-%cpu             # Sort by CPU
top                             # Interactive monitoring
kill -9 PID                     # Force kill
kill -HUP PID                   # Send HUP signal
pidof processname                # Find PID
```

### Network Services
```bash
nmap localhost                  # Port scan
netstat -tuln                   # Show listening ports
/etc/rc.d/rc.DAEMON start       # Start service
/etc/rc.d/rc.DAEMON stop        # Stop service
ps aux | grep daemon            # Check running
```

### Email
```bash
mail -s "subject" user          # Send email
mail                            # Read email
echo "body" | mail -s "subj" user  # Pipe to mail
telnet localhost 25             # Test SMTP
telnet localhost 110            # Test POP3
```

### File Sharing
```bash
smbpasswd -a bob                # Add Samba user
/etc/rc.d/rc.samba start        # Start Samba
mount -t cifs //IP/share ~/mnt  # Mount share
umount ~/mnt                    # Unmount share
```

---

## Lab Assessment Structure

### Required Deliverables

Each lab requires:

1. **Completion of Core Exercises**
   - Lab 3: Exercises 3.1-3.4 (all required)
   - Lab 4: Exercises 4.1-4.4 (all required)
   - Lab 5: Exercises 5.1-5.3 (all required)
   - Lab 6: Exercises 6.1-6.3 (all required)

2. **Logbook Documentation**
   - Step-by-step walkthroughs
   - Screenshots of key operations
   - Answer to exercise questions
   - Explanations of results

3. **Evidence of Understanding**
   - Screenshots demonstrating success
   - Output of commands
   - Answers to assessment questions
   - Proper academic citations

### Assessment Criteria

- **Completeness**: All required exercises finished
- **Accuracy**: Correct configurations and commands
- **Documentation**: Clear, detailed logbook entries
- **Understanding**: Answers show comprehension
- **Screenshots**: Visual proof of successful completion

---

## Prerequisites

### System Requirements
- Slackware Linux system (or compatible)
- Root access for system configuration
- Internet connectivity
- Windows host machine (for Labs 5, 6)
- Terminal/SSH access

### Knowledge Requirements
- Basic Linux command line usage
- File navigation and manipulation
- Basic shell commands
- Understanding of users and permissions
- Text editor proficiency (vi/vim or nano)

### Prerequisite Labs
- Must complete Linux Tutorials first:
  - Basic Linux
  - vi and File permissions
  - Further file handling
  - Redirection and Wildcards
  - Filename conventions and getting help

---

## File Structure

```
Computer Systems and Servers/
├── README.md                      (this file)
├── Lab3/                          (Shell scripting and users)
│   ├── README.md
│   ├── exercise-3.1/
│   ├── exercise-3.2/
│   ├── exercise-3.3/
│   ├── exercise-3.4/
│   └── exercise-3.5/
├── Lab4/                          (Daemons and processes)
│   ├── README.md
│   ├── exercise-4.1/
│   ├── exercise-4.2/
│   ├── exercise-4.3/
│   ├── exercise-4.4/
│   └── exercise-4.5/
├── Lab5/                          (Samba file sharing)
│   ├── README.md
│   ├── exercise-5.1/
│   ├── exercise-5.2/
│   ├── exercise-5.3/
│   └── exercise-5.4/
└── Lab6/                          (Email systems)
    ├── README.md
    ├── exercise-6.1/
    ├── exercise-6.2/
    ├── exercise-6.3/
    └── exercise-6.4/
```

Each exercise directory contains:
- **README.md**: Detailed instructions and reference material
- **Bash scripts**: Automated setup/testing (prefixed with meaningful names)
- **Configuration files**: Examples and templates

---

## Key Technologies Covered

### Linux/UNIX
- Process management and signals
- User and group management
- File permissions and ownership
- Shell scripting and automation
- Daemon configuration

### Networking
- TCP/IP protocols
- Port scanning and service discovery
- SMTP and POP3 protocols
- SMB/CIFS file sharing
- inetd super-server daemon

### Services
- sendmail (SMTP)
- in.telnetd (Telnet)
- vsftpd (FTP)
- Samba (SMB file sharing)
- POP3 mail server

### Security Concepts
- Principle of least privilege
- File permission models
- User access control
- Network service security
- Email protocol security
- Encryption basics (optional PGP)

---

## Best Practices Learned

### System Administration
- ✓ Use minimal necessary permissions (not 777)
- ✓ Use groups for shared access
- ✓ Secure configuration files
- ✓ Regular backups of critical data
- ✓ Monitor running services

### Network Services
- ✓ Enable only necessary services
- ✓ Configure services restrictively
- ✓ Use secure protocols (SSH, SFTP)
- ✓ Avoid plaintext protocols (Telnet)
- ✓ Restrict network access

### Shell Scripting
- ✓ Always use shebang (#!)
- ✓ Make scripts executable (chmod +x)
- ✓ Document script purpose
- ✓ Use meaningful variable names
- ✓ Error handling in scripts

### Documentation
- ✓ Document system changes
- ✓ Keep configuration backups
- ✓ Maintain audit trails
- ✓ Clear logging
- ✓ Regular testing of procedures

---

## Troubleshooting Guide

### General Issues

**Command not found**:
```bash
which command              # Find command
type command              # Show type
/full/path/to/command     # Use full path
sudo apt-get install pkg  # Install missing
```

**Permission denied**:
```bash
whoami                    # Check current user
id                        # Show user info
sudo command              # Run as root
chmod +x file             # Make executable
```

**Service not running**:
```bash
ps aux | grep service     # Check if running
/etc/rc.d/rc.service start # Start service
systemctl status service  # Check status
tail -f /var/log/...      # View logs
```

### Lab-Specific

**See individual lab README.md files for specific troubleshooting**:
- [Lab 3 Troubleshooting](Lab3/README.md#troubleshooting)
- [Lab 4 Troubleshooting](Lab4/README.md#troubleshooting-guide)
- [Lab 5 Troubleshooting](Lab5/README.md#troubleshooting-guide)
- [Lab 6 Troubleshooting](Lab6/README.md#troubleshooting)

---

## Time Estimates

| Lab | Difficulty | Duration | Type |
|-----|-----------|----------|------|
| **Lab 3** | Beginner | 1.5 hrs | Foundations |
| **Lab 4** | Intermediate | 2 hrs | Services |
| **Lab 5** | Intermediate | 1.5 hrs | Networking |
| **Lab 6** | Intermediate | 2 hrs | Applications |
| **Total** | - | **~7 hours** | Series |

*Note: Times include reading, executing, and documenting. Additional time needed for optional exercises.*

---

## Learning Outcomes

### By Lab 3, you should be able to:
- Create executable bash scripts
- Manage Linux users and groups
- Understand and apply file permissions correctly
- Apply principle of least privilege
- Use vi editor effectively

### By Lab 4, you should be able to:
- Monitor and manage running processes
- Discover network services via port scanning
- Understand and use UNIX signals
- Configure internet services via inetd
- Restart services cleanly

### By Lab 5, you should be able to:
- Create Samba users
- Configure file shares
- Access Linux shares from Windows
- Mount Windows shares on Linux
- Understand SMB/CIFS protocol

### By Lab 6, you should be able to:
- Send email via command line
- Read and manage email
- Interact directly with SMTP and POP3 servers
- Understand email protocol flow
- Explain email security concepts

---

## Academic Integrity

When completing this lab series:
- ✓ Do your own work
- ✓ Cite sources and references
- ✓ Use Harvard referencing style
- ✓ Document your process
- ✓ Explain your understanding
- ✗ Don't copy others' work
- ✗ Don't plagiarize documentation
- ✗ Don't share answers

---

## Getting Help

### Resources Available
- Lab README files (each exercise directory)
- Man pages (`man command`)
- Online documentation
- Professor office hours
- Lab discussion forums

### How to Ask for Help
1. Read relevant README.md first
2. Check man pages
3. Try the troubleshooting section
4. Ask specific questions with context
5. Show what you've already tried

---

## Next Steps After Completion

### Further Learning
- Advanced shell scripting (bash, perl, python)
- System administration certification
- Network administration
- Security and penetration testing
- Cloud infrastructure

### Real-World Applications
- System administration roles
- DevOps engineering
- Security operations
- IT infrastructure management
- Automation and scripting roles

---

## References and Standards

### Email Protocols
- **RFC 5321**: SMTP Specification
- **RFC 3110**: POP3 Specification
- **RFC 3501**: IMAP Specification

### File Sharing
- **RFC 1002**: NetBIOS over TCP/IP
- **RFC 1738**: Uniform Resource Locators (URLs)

### Security
- **RFC 4880**: OpenPGP Message Format
- **NIST Cybersecurity Framework**
- **CIS Controls**

### Linux
- **Linux Kernel Documentation**
- **Linux Foundation Guides**
- **GNU Coreutils Manual**

---

## Revision History

| Date | Version | Changes |
|------|---------|---------|
| 2024 | 1.0 | Initial creation of complete lab series |

---

## Support

For issues or questions:
1. Review the relevant lab README
2. Check troubleshooting sections
3. Consult man pages
4. Contact your instructor
5. Use lab support resources

---

## Conclusion

This lab series provides comprehensive hands-on training in Linux system administration, from basic user management through advanced networking services. By completing all exercises and documenting your work thoroughly, you will gain practical experience essential for system administration roles.

**Good luck with your labs!**

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University  
**Last Updated**: December 2024
