# Exercise 6.3: Exploring Mail

## Objective
Understand email systems at protocol level by interacting with SMTP and POP3 servers directly, and exploring the mail utility's capabilities.

## Prerequisites
- Logged in as bob (not root)
- sendmail (SMTP) enabled on port 25
- POP3 enabled on port 110 (needs to be enabled in inetd.conf)
- Access to mail utility
- Ability to use telnet

## Important Note
Complete all tasks as bob user (not root):
```bash
su bob
# Password: bob
```

## Part 1: Mail Utility Exploration

### Task 1.1: Learn Mail Commands

```bash
mail
# At & prompt, type:
& ?        # Show help
```

**Common commands in mail**:
| Command | Action |
|---------|--------|
| `?` | Help |
| `p` | Print (current) |
| `n` | Next |
| `-` | Previous |
| `h` | Headers |
| `d` | Delete |
| `u` | Undelete |
| `r` | Reply |
| `R` | Reply all |
| `f` | Forward |
| `s file` | Save to file |
| `!cmd` | Execute shell command |
| `q` | Quit |
| `x` | Exit without changes |

### Task 1.2: Basic Mail Operations

#### Read Messages
```bash
mail
& p        # Print current
& n        # Next message
& 1        # Jump to message 1
```

#### Reply to Message
```bash
& r
# You'll be prompted to compose reply
Subject: RE: original subject
# Type reply body
# End with .
```

#### Send New Message (from mail)
```bash
& m recipient@localhost
Subject: New message
# Type body
.
```

#### Save Message to File
```bash
& s /tmp/saved_message
# Current message saved to file
```

#### Delete and Undelete
```bash
& d        # Mark for deletion
& u        # Undelete
& d 2 3    # Delete messages 2 and 3
```

#### Execute Shell Command
```bash
& ! ls     # Run ls command
```

#### Quit Mail
```bash
& q        # Quit and apply deletions
& x        # Exit without changes
```

### Task 1.3: Mail Configuration

Mail can be customized with ~/.mailrc:

```bash
cat ~/.mailrc
```

Example ~/.mailrc:
```
set ask
set asksub
set autoprint
set indentprefix=">"
```

---

## Part 2: SMTP Protocol (Email Sending)

### Background: SMTP
- **Protocol**: Simple Mail Transfer Protocol
- **Port**: 25
- **Purpose**: Send messages to mail server
- **Method**: Text-based protocol using telnet
- **Server**: sendmail (or postfix, exim, etc.)

### Task 2.1: SMTP Session from Windows

From your Windows host machine:

```cmd
telnet 192.168.1.100 25
```

Replace 192.168.1.100 with Slackware IP.

### Task 2.2: SMTP Session from Linux

From Linux (if in same terminal as telnet):

```bash
telnet localhost 25
```

### SMTP Session Steps

#### Step 1: Connect and Greet
```
S: (telnet connected)
R: 220 mycomputer.local ESMTP Sendmail 8.14.4/8.14.4; Mon, 10 Jan 2022 14:35:45 -0800

S: HELO mycomputer
R: 250 mycomputer.local Hello localhost [127.0.0.1], pleased to meet you
```

**Commands**:
- `HELO hostname` - Hello command (basic SMTP)
- `EHLO hostname` - Extended hello (modern SMTP)

#### Step 2: Specify Sender

```
S: MAIL FROM:<bob@localhost>
R: 250 2.1.0 <bob@localhost>... Sender ok
```

#### Step 3: Specify Recipient

```
S: RCPT TO:<bob@localhost>
R: 250 2.1.5 <bob@localhost>... Recipient ok
```

Can repeat for multiple recipients:
```
S: RCPT TO:<smith@localhost>
R: 250 2.1.5 <smith@localhost>... Recipient ok
```

#### Step 4: Send Message Body

```
S: DATA
R: 354 Enter mail, end with "." on a line by itself

S: From: "Bob" <bob@localhost>
S: Subject: Test Email
S: To: bob@localhost
S: 
S: This is the email body.
S: It can have multiple lines.
S: .
R: 250 2.0.0 Message accepted for delivery
```

**Important**: 
- Blank line after headers
- Message ends with `.` on its own line

#### Step 5: Quit

```
S: QUIT
R: 221 2.0.0 mycomputer.local closing connection
(Connection closes)
```

### Complete SMTP Session Example

```
telnet localhost 25
Trying 127.0.0.1...
Connected to localhost.
Escape character is '^]'.
220 mycomputer.local ESMTP Sendmail 8.14.4/8.14.4

HELO mycomputer
250 mycomputer.local Hello localhost [127.0.0.1], pleased to meet you

MAIL FROM:<bob@localhost>
250 2.1.0 <bob@localhost>... Sender ok

RCPT TO:<bob@localhost>
250 2.1.5 <bob@localhost>... Recipient ok

DATA
354 Enter mail, end with "." on a line by itself

From: "Bob" <bob@localhost>
Subject: Have you seen my white rabbit?
To: bob@localhost
Content-Type: text/plain

I'm most concerned.
I fear he may have fallen down a hole.
.
250 2.0.0 Message accepted for delivery

QUIT
221 2.0.0 mycomputer.local closing connection
Connection closed by foreign host.
```

### SMTP Response Codes

| Code | Meaning |
|------|---------|
| 220 | Service ready |
| 250 | Requested mail action ok |
| 354 | Start mail input |
| 421 | Service not available |
| 450 | Requested action not taken (temp error) |
| 500 | Syntax error |
| 550 | Requested action not taken (user unknown) |

---

## Part 3: POP3 Protocol (Email Retrieval)

### Background: POP3
- **Protocol**: Post Office Protocol 3
- **Port**: 110
- **Purpose**: Retrieve mail from server
- **Method**: Text-based protocol using telnet
- **Servers**: POP3 daemon (in inetd)

### Enable POP3 in inetd.conf

First, POP3 must be enabled:

```bash
# As root:
sudo vi /etc/inetd.conf

# Find and uncomment POP3 line:
# #pop3   stream  tcp     nowait  root    /usr/sbin/in.popd in.popd

# Remove the # at beginning:
pop3   stream  tcp     nowait  root    /usr/sbin/in.popd in.popd

# Restart inetd:
sudo kill -HUP $(pidof inetd)

# Verify port is open:
nmap localhost | grep 110
```

### Task 3.1: POP3 Session

```bash
telnet localhost 110
```

### POP3 Session Steps

#### Step 1: Connect
```
Trying 127.0.0.1...
Connected to localhost.
+OK POP3 server ready <1896.697170952@mailgate>
```

#### Step 2: Login

```
S: USER bob
R: +OK bob

S: PASS bob
R: +OK bob's maildrop has 2 messages (320 octets)
```

**Response meaning**:
- `+OK` = Success
- `2 messages` = 2 emails in mailbox
- `320 octets` = Total size in bytes

#### Step 3: List Messages

```
S: STAT
R: +OK 2 320
(means 2 messages, 320 bytes total)

S: LIST
R: +OK 2 messages:
R: 1 100
R: 2 220
R: .
(Message 1 is 100 bytes, message 2 is 220 bytes)
```

#### Step 4: Read Message

```
S: RETR 1
R: +OK 100 octets
R: (message 1 content here)
R: .

S: RETR 2
R: +OK 220 octets
R: (message 2 content here)
R: .
```

#### Step 5: Delete Message

```
S: DELE 1
R: +OK message 1 deleted

S: RSET
R: +OK reset
(RSET unmarks deleted messages)
```

#### Step 6: Quit

```
S: QUIT
R: +OK Bye
(Connection closes, deletions are applied)
```

### Complete POP3 Session Example

```
telnet localhost 110
+OK POP3 server ready <1896.697170952@mailgate>

USER bob
+OK bob

PASS bob
+OK bob's maildrop has 2 messages (320 octets)

STAT
+OK 2 320

LIST
+OK 2 messages:
1 100
2 220
.

RETR 1
+OK 100 octets
Return-Path: <root@localhost>
Received: (from root@localhost)
        by mycomputer.local (8.14.4/8.14.4)
        id ABC123; Mon, 10 Jan 2022 14:35:45 -0800
Message-ID: <200201101435.ABC123@mycomputer.local>
From: root@localhost
Subject: Test Message
To: bob@localhost
Status: RO

This is the test message body.
.

QUIT
+OK Bye
Connection closed by foreign host.
```

### POP3 Commands Reference

| Command | Purpose |
|---------|---------|
| `USER username` | Specify username |
| `PASS password` | Specify password |
| `STAT` | Get mailbox statistics |
| `LIST` | List messages |
| `RETR n` | Retrieve message n |
| `DELE n` | Mark message n for deletion |
| `RSET` | Unmark all deletions |
| `QUIT` | Logout (apply deletions) |
| `TOP n lines` | Get first n lines of message |
| `UIDL` | Get unique message IDs |

---

## Part 4: Security Implications

### SMTP Security
- **Plaintext**: Username/password transmitted unencrypted
- **Authentication**: No built-in user auth (relies on IP trust)
- **Relay**: Open relay = spam vulnerability
- **Modern**: SMTP-AUTH and TLS/SSL

### POP3 Security  
- **Plaintext**: Username and password visible
- **Better**: POP3S (POP3 + SSL/TLS, port 995)
- **Alternative**: IMAP (port 143) or IMAPS (port 993)

### Recommendations
- ✓ Use SMTP with SMTP-AUTH
- ✓ Use TLS/SSL encryption
- ✗ Don't allow unencrypted plaintext passwords
- ✗ Don't allow open relay
- ✓ Restrict SMTP to authenticated users

---

## Part 5: Assessment Questions

### Questions to Answer

1. **What is SMTP and what ports does it use?**
   Answer: Simple Mail Transfer Protocol (SMTP) is used for sending mail. Default port is 25. Modern servers often use 587 (submission) with SMTP-AUTH.

2. **What is POP3 and what ports does it use?**
   Answer: Post Office Protocol 3 (POP3) retrieves mail from server. Default port is 110. Secure version (POP3S) uses port 995.

3. **What's the difference between SMTP and POP3?**
   Answer: SMTP sends mail (client to server). POP3 retrieves mail (server to client).

4. **What is the format of an SMTP DATA message?**
   Answer: Headers (From, Subject, To, etc.), blank line, body text, period on own line.

5. **How do you enable POP3 in inetd?**
   Answer: Uncomment POP3 line in /etc/inetd.conf, run testparm, restart with kill -HUP $(pidof inetd).

6. **Why is plaintext SMTP/POP3 insecure?**
   Answer: Passwords and messages are visible to network eavesdroppers.

---

## Files in This Exercise
- `README.md` - This file with mail, SMTP, and POP3 instructions
- `smtp_session.txt` - Example SMTP session
- `pop3_session.txt` - Example POP3 session
- `email_protocols.sh` - Script to display protocol information
