# Exercise 6.1: Sending Email Using mail

## Objective
Learn to compose and send emails using the command-line mail utility.

## Background

### Mail Utility
- **Command**: `mail`
- **Purpose**: Send and receive email from command line
- **Simple**: Easy to use for basic email tasks
- **Limitations**: No attachment support (use mutt/alpine instead)
- **Output redirection**: Can pipe content to mail

## Prerequisites
- sendmail daemon running: `ps aux | grep sendmail`
- user bob exists
- System hostname configured
- Network mail service functional

## Task 1: Send Email to Local User

### Basic Syntax
```bash
mail -s "subject" recipient@localhost
# Type message body
# Press Enter after each line
# End with: . (dot on its own line)
```

### Example: Send to bob
```bash
mail -s "testing-mail" bob@localhost
hello
this is a test
.
```

**Output**:
```
EOT
```

The email is now queued for delivery to bob on the local machine.

## Task 2: Send Email with File Input

### Using Redirection
```bash
# If message is in a file:
mail -s "subject" recipient < message.txt
```

### Example
```bash
# Create message file:
echo "Email body." > message.txt

# Send:
mail -s "Hello" bob@localhost < message.txt
```

## Task 3: Send Email with Piping

### Using echo and Pipe
```bash
echo "Email body." | mail -s "Subject" recipient
```

### Example with Multiple Recipients

**Basic**:
```bash
echo "Welcome to Network Computer Systems" | \
  mail -s "Hello world" bob@localhost
```

### Add Carbon Copy (Cc)

```bash
mail -s "subject" -c cc@localhost recipient@localhost
```

**Example**:
```bash
echo "Email body" | mail -s "Hello" bob@localhost -c smith@localhost
```

**Format**:
- `-c` or `-cc`: Carbon copy (visible to all)

### Add Blind Carbon Copy (Bcc)

```bash
mail -s "subject" -b bcc@localhost recipient@localhost
```

**Example**:
```bash
echo "Email body" | mail -s "Hello" bob@localhost -b root@localhost
```

**Format**:
- `-b` or `-bcc`: Blind carbon copy (hidden from recipients)

## Complete Command Reference

### Basic Command Structure
```bash
mail [options] recipient
```

### Common Options

| Option | Purpose | Example |
|--------|---------|---------|
| `-s subject` | Email subject | `mail -s "Test" bob@localhost` |
| `-c cc@email` | Carbon copy | `mail -c smith@localhost ...` |
| `-b bcc@email` | Blind carbon copy | `mail -b root@localhost ...` |
| `-r from@email` | From address | `mail -r sender@localhost ...` |
| `-S variable=value` | Set mail variable | `mail -S "sendmail=/usr/sbin/sendmail"` |

## Tasks to Complete

### Exercise 6.1.1: Send Using Input Prompt

```bash
mail -s testing-mail bob@localhost
hello
this is a test
.
```

**Answer questions**:
- How many lines are in the message?
- What happens after typing the dot?
- Is the email immediately delivered?

### Exercise 6.1.2: Send Using File

```bash
# Create message file:
cat > message.txt << EOF
This is a test email message.
It was created as a file.
EOF

# Send the email:
mail -s "File Test" bob@localhost < message.txt
```

**Answer questions**:
- How does file input differ from interactive input?
- What are the advantages/disadvantages?

### Exercise 6.1.3: Send Using Piping

```bash
echo "This email was sent using echo and pipe" | \
  mail -s "Pipe Test" bob@localhost
```

**Answer questions**:
- What's the difference between piping and file redirection?
- When would you use each method?

### Exercise 6.1.4: Complex Email

```bash
# Send to bob with cc to smith and bcc to root:
echo "Test with multiple recipients" | \
  mail -s "MultiRecipient Test" bob@localhost \
    -c smith@localhost \
    -b root@localhost
```

**Answer questions**:
- What's the difference between -c and -b?
- Who sees what in each case?

## Understanding the Command

### The Example Command

```bash
echo "Welcome to Network Computer Systems" | \
  mail -s "Hello world" bob@Bry021.bryant \
    -c smith@Bry021.bryant \
    -b root@Bry021.bryant
```

**Breakdown**:
- **echo**: Output the message text
- **|**: Pipe output to mail command
- **-s "Hello world"**: Set subject
- **bob@Bry021.bryant**: Primary recipient
- **-c smith@...**: Carbon copy smith
- **-b root@...**: Blind carbon copy root

**Email recipients**:
- **To**: bob@Bry021.bryant (primary)
- **Cc**: smith@Bry021.bryant (visible to all)
- **Bcc**: root@Bry021.bryant (hidden)

### Addressing Formats

| Format | Example | Purpose |
|--------|---------|---------|
| Local user | `bob` | User on local machine |
| localhost | `bob@localhost` | User on local machine (explicit) |
| Domain name | `bob@example.com` | User on domain |
| Hostname | `bob@hostname.example` | Use hostname |
| IP address | `bob@192.168.1.100` | Use IP (less common) |

## Limitations of mail

### No Attachment Support
```bash
# This won't work:
mail -s "Subject" bob@localhost -attach file.pdf  # ✗ Not supported
```

**Alternatives for attachments**:
- Use `mutt`:
  ```bash
  echo "Body" | mutt -s "Subject" -a attachment.pdf -- bob@localhost
  ```
- Use `alpine`:
  - Interactive interface with attachment support
- Use programmatic tools:
  - Perl Mail::Sendmail
  - Python smtplib

## Verification

### Check Mail Delivery

After sending email to bob, log in as bob and check:

```bash
su bob
mail
```

You should see the sent email in bob's mailbox.

## Scripting with mail

### Send Multiple Emails
```bash
#!/bin/bash

for user in bob smith root; do
  echo "Message for $user" | \
    mail -s "Notification" $user@localhost
done
```

### Send from Script with Error Handling
```bash
#!/bin/bash

MESSAGE="Test email"
RECIPIENT="bob@localhost"
SUBJECT="Test"

if echo "$MESSAGE" | mail -s "$SUBJECT" "$RECIPIENT" 2>/dev/null; then
  echo "Email sent successfully"
else
  echo "Email send failed"
fi
```

## Email Flow in Linux

### Mail Queue
```bash
# View mail queue (if not immediately delivered):
mailq
# or
/usr/sbin/sendmail -bp
```

### Check sendmail Status
```bash
ps aux | grep sendmail
# Should show running sendmail daemon

# Restart sendmail:
/etc/rc.d/rc.sendmail restart
```

### Mail File Locations
```bash
/var/spool/mail/        # User mailboxes
/var/spool/mqueue/      # Mail queue (temporarily stored)
/var/log/mail.log        # Mail logs
```

## Troubleshooting

### Email Not Sending
```bash
# Check sendmail is running:
ps aux | grep sendmail

# Check mail queue:
mailq

# Check for errors:
tail -f /var/log/mail.log
```

### "Mail command not found"
```bash
# Install mailutils:
sudo apt-get install mailutils    # Debian/Ubuntu
sudo yum install mailx            # CentOS/RHEL
```

### "User unknown"
```bash
# Verify recipient exists:
id bob

# Check mail alias:
cat /etc/aliases
newaliases
```

## Files in This Exercise
- `README.md` - This file with mail command instructions
- `send_email.sh` - Optional script for automated email sending
