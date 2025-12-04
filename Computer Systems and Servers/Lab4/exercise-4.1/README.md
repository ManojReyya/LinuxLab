# Exercise 4.1: Exploring Currently Running Processes

## Objective
Identify and document the most CPU-intensive processes running on the system using process monitoring tools.

## Tasks

### 1. Find Total Number of Processes
Use the following commands to determine how many processes are currently running:

```bash
ps aux | wc -l
```

This counts all lines from `ps aux` output (including header, so subtract 1 for actual count).

### 2. List Top 10 CPU-Intensive Processes
Multiple approaches:

#### Method 1: Using top (interactive)
```bash
top
# Press 'q' to quit
# By default sorted by CPU usage (%CPU column)
```

#### Method 2: Using ps with sorting
```bash
ps aux --sort=-%cpu | head -11
# First line is header, next 10 are top processes
```

#### Method 3: Using ps with less for scrolling
```bash
ps aux | sort -k3 -nr | head -11
# Sort by column 3 (CPU%), descending, show top 11 (header + 10)
```

## Expected Output

### ps aux Column Reference
| Column | Meaning |
|--------|---------|
| USER | Process owner |
| PID | Process ID |
| %CPU | CPU usage percentage |
| %MEM | Memory usage percentage |
| VSZ | Virtual memory size (KB) |
| RSS | Resident set size (KB) |
| TTY | Terminal type |
| STAT | Process state (S=sleeping, R=running, etc.) |
| START | When process started |
| TIME | CPU time used |
| COMMAND | Command that started the process |

### Sample Output
```
USER       PID %CPU %MEM   VSZ   RSS TTY STAT START   TIME COMMAND
root         1  0.0  0.1  1234  2345 ?   Ss   10:30   0:00 /sbin/init
root       100  0.5  0.3  5678  7890 ?   Ss   10:31   0:02 /usr/sbin/sshd
bob        250  1.2  2.5 23456 45678 ?   S    10:35   0:15 /usr/bin/firefox
...
```

## Common System Processes

### System Processes (typically at low CPU usage)
| Process | Purpose |
|---------|---------|
| init (PID 1) | System initialization and process supervision |
| sshd | SSH daemon for remote login |
| inetd | Internet service daemon (super-server) |
| sendmail | Email service daemon |
| syslogd | System logging daemon |
| smbd | Samba file sharing daemon |
| nmbd | NetBIOS name service daemon |
| crond | Cron job scheduler daemon |

### User Processes (vary based on running applications)
| Process | Purpose |
|---------|---------|
| bash/sh | Shell interpreter |
| X11 | X Window System display server |
| firefox/chrome | Web browser |
| vim/emacs | Text editor |
| gcc/make | Compilation tools |

## Commands for More Details

### Get More Information About a Process
```bash
man processname
# Display manual page for the process
```

### View Process in More Detail
```bash
ps aux | grep processname
# Show specific process details
```

### Real-time Process Monitoring
```bash
top
# Interactive: press h for help, q to quit, k to kill process
```

### Show Process Tree
```bash
pstree
# Display process hierarchy
```

### Monitor CPU Usage by Process
```bash
ps aux --sort=-%cpu | head -20
```

### Monitor Memory Usage by Process
```bash
ps aux --sort=-%mem | head -20
```

## Recording Your Findings

### Document the Top 10 Processes
For each of the 10 most CPU-intensive processes, record:

| # | PID | %CPU | %MEM | Command | Description (1 sentence) |
|---|-----|------|------|---------|--------------------------|
| 1 | ... | ... | ... | init | System initialization - parent of all processes |
| 2 | ... | ... | ... | ... | ... |
| ... | ... | ... | ... | ... | ... |

### Example Descriptions
- **init**: System initialization and process supervision - parent of all other processes
- **sshd**: SSH daemon providing secure remote shell access for authenticated users
- **syslogd**: System logging daemon collecting and routing system messages
- **inetd**: Super-server daemon managing internet services on demand
- **smbd**: Samba file and print server providing SMB/CIFS protocol support
- **bash/sh**: Command shell interpreter providing user interface and command execution
- **X11**: X Window System display server providing graphical interface support
- **firefox**: Web browser application for browsing the internet

## Key Concepts

### Process States
- **S (Sleeping)**: Waiting for an event to occur
- **R (Running)**: Currently executing on CPU
- **Z (Zombie)**: Terminated but waiting for parent process
- **T (Stopped)**: Suspended by signal
- **D (Disk Wait)**: Uninterruptible sleep (I/O operation)

### CPU Time vs. Elapsed Time
- **TIME**: Total CPU time the process has used
- **START**: When the process started (clock time)
- **%CPU**: Current CPU usage (snapshot)

### Process Priorities
- **NI (Nice)**: Process priority level (-20 to 19)
- Lower numbers = higher priority

## Assessment Tips
- Be thorough: check multiple times to get different snapshots
- Document your findings with timestamps
- Explain why certain processes are consuming CPU
- Reference man pages for unfamiliar processes

## Files in This Exercise
- `README.md` - This file with instructions and commands
- `process_snapshot.sh` - Optional script to capture process information
