# Exercise 10.1: User and System Information

## Objective
Examine user login history and system information using UNIX tools.

## Tools Overview

### users
Shows list of currently logged-in users:
```bash
users
# Output: bob smith root
```

### who
Shows users + terminal + login time:
```bash
who
# Output:
# bob    tty1    2025-12-04 10:30
# smith  pts/0   2025-12-04 11:15
```

### w
More detailed - shows CPU, idle time:
```bash
w
# USER    TTY    FROM      LOGIN@   IDLE    JCPU    PCPU    WHAT
# bob     tty1   08:45     1.00s    0.06s   0.00s   w
```

### finger
Detailed user information:
```bash
finger bob
# Shows: name, directory, shell, last login, plan

finger
# Lists all logged-in users
```

### last
Shows login/logout history:
```bash
last                  # All logins
last bob              # Bob's logins
last -20              # Last 20 entries
last reboot           # Reboot history
```

### lastb
Shows failed login attempts:
```bash
lastb                 # Failed attempts
lastb -20             # Last 20 failures
```

### uptime
Shows system uptime and load:
```bash
uptime
# 12:30 up 5 days, 3:45, 2 users, load average: 0.8, 0.9, 1.0
```

## Tasks

### 1. Count Login Attempts (past 48 hours)

**Successful Logins**:
```bash
last | head -50  # Show recent logins
# Count entries with dates from last 48 hours
# Check timestamp format
```

**Failed Logins**:
```bash
lastb
# Count entries from last 48 hours
```

### 2. Count System Reboots (past 48 hours)

```bash
last reboot
# Look for entries with dates in last 48 hours
# Count reboot lines only
```

## Expected Output Example

**last output**:
```
bob      tty1     Wed Dec  4 10:30 - 11:00 (00:30)
bob      tty1     Wed Dec  4 09:15 - 10:30 (01:15)
smith    pts/0    Tue Dec  3 14:30 - still logged in
root     tty1     Tue Dec  3 10:00 - 14:30 (04:30)
reboot   system boot   Tue Dec  3 10:00 - still running
bob      tty1     Tue Dec  3 09:00 - 10:00 (01:00)
reboot   system boot   Tue Dec  3 09:00 - 10:00 (01:00)
```

**Count in 48 hours**:
- If current time: Wed Dec 4 12:00
- Past 48 hours: After Tue Dec 3 12:00
- Count entries with that time range

## Creating Test Data

To have data to work with:

```bash
# Create some login history
su bob          # Login as bob
exit            # Logout
su smith        # Login as smith
exit            # Logout

# Create failed login attempts
su bob          # Enter wrong password intentionally
```

## Summary

| Command | Purpose |
|---------|---------|
| **users** | Current logged-in users |
| **who** | Current logins + terminal |
| **w** | Current logins + detailed |
| **finger user** | User information |
| **last** | Login history |
| **lastb** | Failed logins |
| **uptime** | System runtime |
