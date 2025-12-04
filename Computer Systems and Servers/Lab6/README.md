# Lab 6: Email under Linux

## Overview
This lab explores email systems on Linux, including sending and receiving email using command-line utilities, understanding SMTP and POP3 protocols, and email security concepts.

## Learning Objectives
By completing this lab, you will be able to:
- Identify the email daemon and start, stop, and restart it
- Compose and read email on the system as different users
- Send email to different user accounts
- Locate the directory where emails are stored
- Interact with SMTP and POP3 servers directly
- (Optional) Explore IMAP and PGP concepts
- Understand email security implications

## Prerequisites
- Completed: Lab 4 (Daemons and processes)
- Completed: All Linux Tutorials
- bob user account created
- Logged in as root on Slackware machine
- Network connectivity for testing
- sendmail daemon running (or similar SMTP service)

## Lab Structure

### [Exercise 6.1: Sending Email Using mail](exercise-6.1/)
**Duration**: ~15 minutes

Learn various methods to send emails using the mail command and piping.

**Key Concepts**:
- mail command syntax
- File input redirection
- Echo and piping
- Email addressing (local, domain)
- Carbon copy (Cc) and Blind carbon copy (Bcc)
- sendmail daemon

**Commands**:
```bash
mail -s "subject" bob@localhost
echo "body" | mail -s "subject" bob@localhost
mail -s "subject" bob@localhost < message.txt
mail -s "subject" bob@localhost -c cc@localhost
mail -s "subject" bob@localhost -b bcc@localhost
```

**Mail Options**:
| Option | Purpose |
|--------|---------|
| `-s` | Subject line |
| `-c` | Carbon copy |
| `-b` | Blind carbon copy |
| `-r` | From address |

**Tools**:
- `send_email.sh` - Automated email sending script

**Files**:
- `README.md` - Mail command instructions
- `send_email.sh` - Email sending script

---

### [Exercise 6.2: Checking Email](exercise-6.2/)
**Duration**: ~10 minutes

Read incoming emails using the mail utility and understand email delivery.

**Key Concepts**:
- Email delivery to mailboxes
- Mail utility for reading
- Message navigation and operations
- Reply and forward
- Email storage locations
- sendmail queue

**Commands**:
```bash
mail                   # Start mail (read mode)
& p                    # Print current message
& n                    # Next message
& r                    # Reply to current
& d                    # Delete current
& s file               # Save to file
& q                    # Quit mail
```

**Mail Storage**:
```
/var/spool/mail/bob       # bob's mailbox
~/mbox                    # bob's saved messages
/var/spool/mqueue/        # Mail queue
```

**Tools**:
- `check_email.sh` - Script to check email status

**Files**:
- `README.md` - Mail reading instructions
- `check_email.sh` - Email status script

---

### [Exercise 6.3: Exploring Mail](exercise-6.3/)
**Duration**: ~30 minutes

Understand email protocols by interacting directly with SMTP and POP3 servers using telnet.

**Key Concepts**:
- SMTP protocol (email sending)
- POP3 protocol (email retrieval)
- Protocol interaction via telnet
- SMTP commands and responses
- POP3 commands and responses
- Email protocol security
- Enabling services in inetd

**SMTP**: Send email
```
HELO hostname            # Introduce yourself
MAIL FROM:<sender>       # Specify sender
RCPT TO:<recipient>      # Specify recipient
DATA                     # Start message body
(headers and body)
.                        # End message
QUIT                     # Disconnect
```

**POP3**: Retrieve email
```
USER username            # Login username
PASS password            # Login password
STAT                     # Get mailbox stats
LIST                     # List messages
RETR n                   # Retrieve message n
DELE n                   # Delete message n
QUIT                     # Logout
```

**Testing**:
```bash
telnet localhost 25      # Test SMTP
telnet localhost 110     # Test POP3
```

**Port Configuration**:
- SMTP: Port 25 (sendmail)
- POP3: Port 110 (needs inetd.conf enable)

**Tools**:
- `email_protocols.sh` - Display protocol information

**Files**:
- `README.md` - SMTP and POP3 protocol details
- `email_protocols.sh` - Protocol status script

---

### [Exercise 6.4: Optional Exercises](exercise-6.4/)
**Duration**: ~20 minutes (optional)

Explore advanced email concepts: IMAP protocol and PGP encryption.

**Exercise 1: IMAP Protocol**

**IMAP** (Internet Message Access Protocol):
- More advanced than POP3
- Access mail on server (not just download)
- Multi-device synchronization
- Server-side folder management
- Port: 143 (standard), 993 (IMAPS)

**Use IMAP when**:
- Multiple devices
- Need synchronization
- Server-side folder management
- Selective mail download

**Exercise 2: PGP Encryption**

**PGP** (Pretty Good Privacy):
- Public key cryptography
- Encrypt emails end-to-end
- Digital message signatures
- Modern variant: GPG (GnuPG)

**Key Concepts**:
- Public key (share with others)
- Private key (keep secret)
- Encryption (secret communication)
- Signing (authentication/integrity)

**Usage**:
```bash
gpg --gen-key              # Generate keypair
gpg -e -r user file        # Encrypt
gpg -d file.gpg            # Decrypt
gpg --clearsign file       # Sign
gpg --verify file.asc      # Verify signature
```

**When to Use PGP**:
- Maximum security needed
- Don't want server to see content
- Digital signatures required
- Sensitive information

**Files**:
- `README.md` - IMAP and PGP information
- `pgp_setup.sh` - Optional GPG setup script

---

## Quick Start

### 1. Ensure sendmail is Running

```bash
# Check status:
ps aux | grep sendmail

# If not running, start it:
sudo /etc/rc.d/rc.sendmail start
```

### 2. Create and Send Test Email

```bash
# As root, send email to bob:
echo "Test message" | mail -s "Test" bob@localhost
```

### 3. Read Email as bob

```bash
# Switch to bob:
su bob

# Check email:
mail
```

### 4. Interact with SMTP (Optional)

```bash
telnet localhost 25
HELO test
MAIL FROM:<bob@localhost>
RCPT TO:<bob@localhost>
DATA
Subject: Test
Body text
.
QUIT
```

### 5. Enable and Test POP3 (Exercise 6.3)

```bash
# As root:
sudo vi /etc/inetd.conf
# Uncomment pop3 line

testparm
sudo kill -HUP $(pidof inetd)

# Test POP3:
telnet localhost 110
USER bob
PASS bob
STAT
QUIT
```

---

## Key Concepts

### Email Daemons

| Daemon | Purpose | Port |
|--------|---------|------|
| **sendmail** | SMTP server (send) | 25 |
| **in.popd** | POP3 server (receive) | 110 |
| **in.imapd** | IMAP server (advanced) | 143 |

### Email Protocols

| Protocol | Purpose | Port | Direction |
|----------|---------|------|-----------|
| **SMTP** | Send mail | 25/587 | Client→Server |
| **POP3** | Retrieve mail | 110 | Server→Client |
| **IMAP** | Advanced retrieval | 143 | Server→Client |

### Email Security

| Method | Encryption | Auth | Security |
|--------|-----------|------|----------|
| **Plain** | None | None | ✗ Poor |
| **SMTP-AUTH** | None | Yes | ✗ Weak |
| **TLS/SSL** | Transport | Yes | ✓ Good |
| **PGP/GPG** | End-to-end | Signature | ✓✓ Excellent |

---

## Command Reference

### Mail Utility
```bash
mail                       # Read mail
mail -s "subject" bob      # Send mail
echo "body" | mail -s "subject" bob  # Pipe to mail
mail -s "subject" bob < file.txt     # File input
mail -s "subject" bob -c cc@host     # Carbon copy
mail -s "subject" bob -b bcc@host    # Blind carbon copy
```

### Mail Reading Commands
```bash
mail                       # Start mail
& p                        # Print current
& n                        # Next
& d                        # Delete
& r                        # Reply
& s file                   # Save to file
& q                        # Quit
```

### Email Service Management
```bash
/etc/rc.d/rc.sendmail start    # Start sendmail
/etc/rc.d/rc.sendmail stop     # Stop sendmail
ps aux | grep sendmail         # Check status
tail -f /var/log/mail.log      # View logs
```

### Protocol Testing
```bash
telnet localhost 25            # Test SMTP
telnet localhost 110           # Test POP3
nmap localhost -p 25,110,143   # Check ports
```

### Email Storage
```bash
ls /var/spool/mail/            # User mailboxes
mailq                          # View mail queue
/usr/sbin/sendmail -bp         # Alternative queue view
```

---

## Troubleshooting

### Emails Not Delivering
```bash
# Check sendmail is running:
ps aux | grep sendmail

# Check mail queue:
mailq

# Check logs:
tail -f /var/log/mail.log

# Restart sendmail:
sudo /etc/rc.d/rc.sendmail restart
```

### Can't Read Email
```bash
# Verify mailbox exists:
ls -la /var/spool/mail/bob

# Check permissions:
chmod 600 /var/spool/mail/bob

# Check as bob user:
su bob
mail
```

### SMTP Not Responding
```bash
# Check sendmail listening:
netstat -tuln | grep :25

# Check if port 25 is open:
nmap localhost -p 25

# Check firewall:
ps aux | grep iptables
```

### POP3 Not Working
```bash
# Enable in inetd.conf:
sudo vi /etc/inetd.conf
# Uncomment pop3 line

# Verify syntax:
testparm

# Restart inetd:
sudo kill -HUP $(pidof inetd)

# Test:
telnet localhost 110
```

---

## Assessment Requirements

This lab is **assessed**. You must:

1. **Complete exercises 6.1-6.3** (6.4 is optional)
2. **Document in logbook**:
   - Email sending methods (exercise 6.1)
   - Screenshot of email received (exercise 6.2)
   - SMTP session transcript (exercise 6.3)
   - POP3 session transcript (exercise 6.3)
3. **Answer assessment questions**:
   - What is SMTP? What ports?
   - What is POP3? What ports?
   - Difference between SMTP and POP3
   - Email security implications
   - (Optional) IMAP advantages
   - (Optional) PGP encryption concepts

---

## Files and Structure

```
Lab6/
├── README.md (this file)
├── exercise-6.1/
│   ├── send_email.sh
│   └── README.md
├── exercise-6.2/
│   ├── check_email.sh
│   └── README.md
├── exercise-6.3/
│   ├── email_protocols.sh
│   └── README.md
└── exercise-6.4/
    ├── pgp_setup.sh
    └── README.md
```

---

## Next Steps

After completing Lab 6:
- Review all labs (3-6)
- Complete any remaining optional exercises
- Prepare final assessment documentation
- Submit logbook with all required screenshots and answers

---

## Additional Resources

### Email Protocol Standards
- **SMTP**: RFC 5321
- **POP3**: RFC 3110
- **IMAP**: RFC 3501
- **MIME**: RFC 2045-2049
- **OpenPGP**: RFC 4880

### Linux Email Tools
- **mail**: Basic CLI email client
- **mutt**: Advanced CLI email client
- **alpine**: Text-based email client
- **sendmail**: SMTP server
- **postfix**: Modern mail transfer agent
- **dovecot**: POP3/IMAP server
- **gpg**: GnuPG encryption tool

### Security Best Practices
- Use TLS/SSL for email transmission
- Use SMTP-AUTH for authentication
- Encrypt sensitive emails (PGP/S-MIME)
- Don't rely on SMTP for authentication alone
- Consider DKIM/SPF for email validation

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
