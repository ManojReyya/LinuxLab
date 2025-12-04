# Exercise 6.2: Checking Email

## Objective
Verify that email was successfully sent by reading incoming messages as the recipient user.

## Prerequisites
- Completed Exercise 6.1 (sent emails to bob)
- sendmail daemon running
- bob user account exists with non-empty password

## Task: Check Email as bob

### Step 1: Switch to bob Account

```bash
su bob
# Enter password: bob
```

### Step 2: Check for Mail

**Method 1: Check at login**
```bash
# When logging in, you'll see:
You have mail
```

This indicates unread mail in the mailbox.

**Method 2: Check anytime**
```bash
# From bob's shell:
mail
```

**Output**:
```
Mail version 8.1.2. Type ? for help.
"/var/spool/mail/bob": 3 messages 3 unread
>   1 root@localhost      Mon Jan 10 14:35:23 2011  20 line  (Test Message 1)
    2 root@localhost      Mon Jan 10 14:36:15 2011  15 line  (Test Message 2)
    3 root@localhost      Mon Jan 10 14:37:04 2011  18 line  (Test Message 3)
&
```

### Step 3: Read Messages

#### Read First Message
```bash
&
```
(blank prompt, at first message)

**View current message**:
```bash
& p     # Print/display message
```

**Output**:
```
Message 1:
From root@localhost  Mon Jan 10 14:35:23 2011
Subject: Test Message 1
To: bob@localhost

Hello World
& 
```

#### Read Next Message
```bash
& n     # Next message
& p     # Print it
```

#### Read Specific Message
```bash
& 2     # Jump to message 2
& p     # Print message 2
```

## Mail Command Reference

### Reading Email Commands

| Command | Purpose | Example |
|---------|---------|---------|
| `p` | Print (display) current message | `& p` |
| `n` | Next message | `& n` |
| `-` | Previous message | `& -` |
| `1,2,3` | Jump to message | `& 2` |
| `h` | Header summary | `& h` |
| `d` | Delete current message | `& d` |
| `u` | Undelete message | `& u` |
| `s file` | Save message to file | `& s mbox` |
| `r` | Reply to message | `& r` |
| `R` | Reply to all | `& R` |
| `f` | Forward message | `& f` |
| `m` | Mail to new person | `& m bob` |
| `?` | Help | `& ?` |
| `q` | Quit mail | `& q` |
| `x` | Exit without changes | `& x` |

## Step-by-Step Reading Session

### Example Session

```bash
bob@linux$ mail
Mail version 8.1.2. Type ? for help.
"/var/spool/mail/bob": 3 messages 3 unread
>   1 root@localhost      Mon Jan 10 14:35  20  (Test Message 1)
    2 root@localhost      Mon Jan 10 14:36  15  (Test Message 2)
    3 root@localhost      Mon Jan 10 14:37  18  (Test Message 3)

& p                    # Print current message
Message 1:
From root@localhost  Mon Jan 10 14:35:23 2011
Subject: Test Message 1
To: bob@localhost

Hello World

& n                    # Go to next message
Message 2:
From root@localhost  Mon Jan 10 14:36:15 2011
Subject: Test Message 2
To: bob@localhost

This is an email message sent from a file.
It demonstrates file input redirection.

& d                    # Delete message 2
& p                    # Print current (now message 3)
Message 3:
From root@localhost  Mon Jan 10 14:37:04 2011
Subject: Test Message 3
To: bob@localhost

This is a test email with CC

& q                    # Quit (delete deleted, keep read)
Saved 2 messages in /home/bob/mbox
```

## Understanding Mail Output

### Message Listing

```
>   1 root@localhost      Mon Jan 10 14:35:23 2011  20 line  (Test Message 1)
```

**Breakdown**:
- `>` - Current message
- `1` - Message number
- `root@localhost` - From address
- `Mon Jan 10 14:35:23 2011` - Date received
- `20 line` - Message size (lines)
- `(Test Message 1)` - Subject

### Message Header
```
From root@localhost  Mon Jan 10 14:35:23 2011
Subject: Test Message 1
To: bob@localhost
```

**Components**:
- **From**: Sender's address
- **Subject**: Email subject
- **To**: Recipient (bob)
- **Date**: When sent
- **Message-ID**: Unique identifier (sometimes shown)

## Important Considerations

### Email Delivery
- **Local delivery**: Immediate (to /var/spool/mail/)
- **Domain delivery**: May take time (queued in mqueue)
- **Non-existent user**: Bounced back to sender

### Undelivered Mail
```bash
# If mail not delivered immediately, check queue:
mailq
# or
/usr/sbin/sendmail -bp

# Force delivery attempt:
/etc/rc.d/rc.sendmail restart
```

### Location of Mailboxes
```bash
/var/spool/mail/bob        # bob's mailbox file
/var/spool/mail/smith      # smith's mailbox file

# Backup/save location:
~/mbox                      # User's saved mbox file
```

## Verification Tasks

### 1. Verify Exercise 6.1 Emails

After sending emails as root, verify as bob:

```bash
su bob
mail

# You should see emails from Exercise 6.1:
# - Test Message 1
# - Test Message 2 (or more, depending on exercise)
# - Test Message 3
```

### 2. Check All Messages

```bash
& h        # Show header summary
# Lists all messages with numbers
```

### 3. Display Message Content

```bash
& p        # Current message
& 1        # Jump to message 1
& p        # Display message 1
```

### 4. Check Message Count

In the mail prompt:
```
"/var/spool/mail/bob": 3 messages 3 unread
```

Indicates:
- 3 total messages
- 3 unread (haven't been read yet)

### 5. Exit Mail

```bash
& q        # Quit (deletes marked for deletion, saves read)
# or
& x        # Exit without changes (keeps all messages unread)
```

## Sending Replies (Optional)

### Reply to Current Message
```bash
& r
# You'll be prompted to compose a reply
```

### Reply to All
```bash
& R
# Replies to all recipients
```

### Send New Email from Mail
```bash
& m bob@localhost
# Compose new email to bob
```

## Troubleshooting

### "No messages" or Empty Mailbox

**Problem**: You get no messages but Exercise 6.1 was completed

**Solutions**:
1. Check sendmail is running:
   ```bash
   ps aux | grep sendmail
   ```

2. Check mail queue:
   ```bash
   mailq
   ```

3. Check /var/spool/mail/ permissions:
   ```bash
   ls -la /var/spool/mail/bob
   ```

4. Restart sendmail and try again:
   ```bash
   sudo /etc/rc.d/rc.sendmail restart
   ```

### "Permission denied" on mailbox

**Problem**: Can't access own mailbox

**Solution**:
```bash
# Check permissions:
ls -la /var/spool/mail/bob

# Should show:
-rw-------  1 bob mail  /var/spool/mail/bob

# If not, fix:
sudo chown bob:mail /var/spool/mail/bob
sudo chmod 600 /var/spool/mail/bob
```

### Mail Command Not Responding

**Problem**: Mail hangs or won't respond to commands

**Solution**:
- Press Enter to get to & prompt
- Type commands after & prompt
- If frozen: Ctrl+C to exit

## Files in This Exercise
- `README.md` - This file with mail reading instructions
- `check_email.sh` - Optional script to check email status
