# Exercise 4.3: Exploring UNIX Signals

## Objective
Understand UNIX signals and their purposes by examining the signal list and creating a reference table.

## What are UNIX Signals?

**Signals** are asynchronous notifications sent to processes to trigger specific behaviors:
- Interrupt: Stop execution
- Terminate: Kill the process
- Suspend: Pause execution
- Continue: Resume execution
- Reload: Reload configuration files
- Ignore: Do nothing (some signals can be ignored)

## Commands to List Signals

### View All Available Signals
```bash
kill -l
```

Output will show all signal numbers (typically 1-64) and their names.

### View Signal Information
```bash
man 7 signal        # Detailed signal documentation
man signal
```

## Common UNIX Signals Reference

### Essential Signals (1-9)

| # | Name | Purpose | Can Ignore | Default Action |
|---|------|---------|-----------|-----------------|
| 1 | SIGHUP | Hangup (terminal closed) | Yes | Terminate |
| 2 | SIGINT | Interrupt (Ctrl+C) | Yes | Terminate |
| 3 | SIGQUIT | Quit (Ctrl+\\) | Yes | Core dump |
| 4 | SIGILL | Illegal instruction | No | Core dump |
| 5 | SIGTRAP | Trace trap (debugging) | No | Core dump |
| 6 | SIGABRT | Abort signal | No | Core dump |
| 7 | SIGBUS | Bus error | No | Core dump |
| 8 | SIGFPE | Floating point exception | No | Core dump |
| 9 | SIGKILL | Kill signal (force terminate) | **NO** | Terminate (uncatchable) |

### Important Additional Signals (10-31)

| # | Name | Purpose | Can Ignore | Default Action |
|---|------|---------|-----------|-----------------|
| 10 | SIGUSR1 | User-defined signal 1 | Yes | Terminate |
| 11 | SIGSEGV | Segmentation violation (memory fault) | No | Core dump |
| 12 | SIGUSR2 | User-defined signal 2 | Yes | Terminate |
| 13 | SIGPIPE | Broken pipe | Yes | Terminate |
| 14 | SIGALRM | Alarm clock | Yes | Terminate |
| 15 | SIGTERM | Termination signal | Yes | Terminate |
| 17 | SIGCHLD | Child process terminated | Yes | Ignore |
| 18 | SIGCONT | Continue after stop | Yes | Continue |
| 19 | SIGSTOP | Stop process | **NO** | Stop (uncatchable) |
| 20 | SIGTSTP | Terminal stop (Ctrl+Z) | Yes | Stop |

## Signal Handling Examples

### Send Signals to Processes
```bash
kill -1 PID         # SIGHUP (hangup)
kill -2 PID         # SIGINT (interrupt)
kill -9 PID         # SIGKILL (force kill)
kill -15 PID        # SIGTERM (terminate gracefully)
kill -SIGHUP PID    # Alternative format
kill -HUP PID       # Shorthand for SIGHUP
```

### Find Process and Send Signal
```bash
pidof processname           # Find PID
kill -HUP $(pidof inetd)   # Combined command
```

### Interactive Signal Testing
```bash
sleep 100 &                 # Start long-running process
kill -2 %1                  # Send SIGINT to job 1
fg                          # Bring to foreground
```

## Signal Behaviors

### SIGKILL (9) vs SIGTERM (15)

#### SIGTERM (15) - Graceful Termination
```bash
kill -15 PID
# or
kill PID            # Default is SIGTERM
```
- Process can catch and handle
- Process can clean up resources
- Process can ignore the signal
- **Use this first**

#### SIGKILL (9) - Force Termination
```bash
kill -9 PID
# or
kill -KILL PID
```
- Process cannot catch or ignore
- Process terminates immediately
- Resources may not be cleaned up
- **Use only if -15 doesn't work**

### SIGHUP (1) - Reload Configuration
```bash
kill -HUP PID
```
- Commonly used by daemons
- Tells daemon to reload config files
- Example: restarting inetd without losing connections
- See Lab 4.4 for practical example

## Daemon Signal Handling

### Common Daemon Behavior

| Signal | Typical Daemon Response |
|--------|------------------------|
| SIGHUP (1) | Reload configuration file |
| SIGTERM (15) | Graceful shutdown |
| SIGKILL (9) | Forced termination |
| SIGUSR1 (10) | User-defined (varies by daemon) |
| SIGUSR2 (12) | User-defined (varies by daemon) |

### Example: inetd Restart
```bash
# Old way (daemon shutdown and restart):
/etc/rc.d/rc.inetd stop
/etc/rc.d/rc.inetd start

# Better way (reload without interrupt):
kill -HUP $(pidof inetd)
```

## Tasks to Complete

### 1. View System Signals
```bash
kill -l
```

Record all signals from 1-9 and select 5 from 10-31.

### 2. Create Signal Reference Table
Format for your logbook:

#### UNIX Signals 1-9
| Signal # | Signal Name | Purpose | Notes |
|----------|-------------|---------|-------|
| 1 | SIGHUP | Terminal hangup / daemon reload | Can be caught; commonly used with daemons |
| 2 | SIGINT | Keyboard interrupt (Ctrl+C) | Can be caught; graceful termination |
| ... | ... | ... | ... |

#### Additional Signals (Choose 5 from 10-31)
| Signal # | Signal Name | Purpose | Notes |
|----------|-------------|---------|-------|
| 10 | SIGUSR1 | User-defined signal 1 | Application-specific |
| ... | ... | ... | ... |

### 3. Include Source Citations
Reference your sources:
- Linux man pages (man 7 signal)
- Online documentation
- System documentation

Use proper academic referencing (Harvard style mentioned in lab).

## Practical Applications

### Testing Signal Handling
```bash
# Terminal 1: Start a process
sleep 300 &
JOB_ID=$!

# Terminal 2: Send various signals
kill -1 $JOB_ID     # SIGHUP
kill -2 $JOB_ID     # SIGINT
kill -15 $JOB_ID    # SIGTERM
kill -9 $JOB_ID     # SIGKILL (if others don't work)
```

### Scripting with Signals
```bash
# Trap signals in bash scripts
trap 'echo "Interrupt!"; exit' 2    # Handle SIGINT
trap 'echo "Cleanup"; rm tempfile' EXIT  # Handle exit
```

### Monitoring Signal Activity
```bash
strace -e signal processname         # Trace signals
```

## Key Points

✓ **Remember**:
- SIGKILL (9) cannot be caught or ignored
- SIGSTOP (19) cannot be caught or ignored
- SIGTERM (15) is graceful termination
- Daemons often reload config on SIGHUP (1)
- Different daemons may interpret signals differently

✗ **Avoid**:
- Using SIGKILL first (use SIGTERM first)
- Sending signals to system processes (init, kernel)
- Ignoring signals that should be handled

## References

### Man Pages
```bash
man 7 signal        # Comprehensive signal documentation
man kill            # Kill command documentation
man -k signal       # Search for signal-related pages
```

### Common Sources
- Linux Manual Pages (man.linux.org)
- POSIX Signal Specifications
- Linux Foundation Documentation
- University course materials

## Files in This Exercise
- `README.md` - This file with signal reference and explanations
- `signal_reference.sh` - Optional script to display system signals
