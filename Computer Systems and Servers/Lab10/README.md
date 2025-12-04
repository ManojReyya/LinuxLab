# Lab 10: Further UNIX Tools

## Overview
This lab introduces advanced UNIX utilities for user management, file linking, file management, compression, and archiving.

## Learning Objectives
By completing this lab, you will be able to:
- Use tools like `finger`, `who`, `w`, `last` to find user information
- Create and manage symbolic and hard links
- Understand differences between symlinks and hardlinks
- Compress and archive files using tar, cpio, gzip, compress
- Use diff and find for file management
- Backup and restore files using multiple tools

## Prerequisites
- Completed: Labs 3-9
- Understanding of Linux file system
- Shell scripting experience
- File permissions knowledge

---

## [Exercise 10.1: User and System Information](exercise-10.1/)
**Duration**: ~15 minutes

Use UNIX tools to examine user login history and system status.

**Key Concepts**:
- User login tracking
- System uptime and load
- Login attempt auditing
- User information commands

**Commands**:
```bash
users                       # List logged-in users
who                        # Show users + terminal + time
w                          # More detailed (CPU, idle)
finger username            # Detailed user info
last                       # Login history
last -50                   # Last 50 logins
last bob                   # Bob's login history
last reboot                # Reboot history
lastb                      # Failed login attempts
uptime                     # System uptime
```

### Answer Key Example

**1. Login attempts in past 48 hours**:
```bash
last | head -20    # Get recent logins
# Count entries with dates from last 48 hours

lastb | head -20   # Failed attempts
# Count entries from last 48 hours
```

**2. System reboots in past 48 hours**:
```bash
last reboot | head -10
# Count reboot entries dated within 48 hours
```

---

## [Exercise 10.2: Symbolic and Hard Links](exercise-10.2/)
**Duration**: ~25 minutes

Create and understand different types of file links.

**Key Concepts**:
- Symbolic (soft) links - shortcuts to files
- Hard links - direct inode references
- Link behavior with file movement/deletion
- whereis and file lookup

### Symlink vs Hardlink Comparison

| Aspect | Symlink | Hardlink |
|--------|---------|----------|
| **Type** | Pointer/shortcut | Direct inode ref |
| **Create** | `ln -s target link` | `ln target link` |
| **Size** | Small (path name) | Same as original |
| **Move original** | Breaks (dead link) | Still works |
| **Delete original** | Breaks | Still accessible |
| **Cross filesystem** | Yes | No |
| **Directories** | Can link | Cannot (usually) |
| **Display** | Shows as `->` | Identical files |

### Commands

**Create Symlink**:
```bash
ln -s /path/to/original /path/to/link
ls -l   # Shows: link -> original
```

**Create Hardlink**:
```bash
ln /path/to/original /path/to/link
ls -l   # Shows same inode number
```

**Find where command is**:
```bash
whereis mail
# Output: mail: /bin/mail /usr/bin/mailx ...

ls -l /bin/mail
# Shows symlink to /usr/bin/mailx
```

### Exercise Tasks

1. **Create symlink to file**
   - View symlink: `ls -l` shows `->` pointer
   - Edit original: changes visible through symlink
   - Move original: symlink breaks (shows error)

2. **Create hardlink to file**
   - Same inode numbers: `ls -i`
   - Edit original: visible in hardlink
   - Move original: hardlink still works
   - Delete original: hardlink still has data

3. **Differences Explained**:
   - **Symlink**: Points to filename (breaks if file moves)
   - **Hardlink**: Points to data (survives if file moves)

---

## [Exercise 10.3: File Compression and Backup](exercise-10.3/)
**Duration**: ~20 minutes

Archive and compress files using multiple methods.

**Key Concepts**:
- tar archiving (no compression)
- cpio archiving alternative
- gzip compression
- compress utility
- Archive vs compression difference

### TAR Archive

**Create**:
```bash
tar -cvf archive.tar directory/
# -c: create, -v: verbose, -f: file
```

**List**:
```bash
tar -tvf archive.tar
```

**Extract**:
```bash
tar -xvf archive.tar
```

### CPIO Archive

**Create**:
```bash
find . -print -depth | cpio -ov -H tar > archive.tar
# -o: output, -v: verbose, -H tar: tar format
```

**List**:
```bash
cpio -tv < archive.tar
```

**Extract**:
```bash
cpio -idv < archive.tar
# -i: input, -d: create dirs, -v: verbose
```

### Compression

**gzip**:
```bash
gzip filename              # Creates filename.gz
gzip -d filename.gz        # Decompress
gunzip filename.gz         # Shorthand
zcat filename.gz | less    # View without extracting
```

**compress**:
```bash
compress filename          # Creates filename.Z
compress -d filename.Z     # Decompress
uncompress filename.Z      # Shorthand
```

### Combined: Archive + Compress

**With tar + gzip**:
```bash
tar -cvf archive.tar.gz directory/  # Does both
tar -xvf archive.tar.gz             # Extracts both
```

**With tar + compress**:
```bash
tar -cvf archive.tar.Z directory/   # tar + compress
tar -xvf archive.tar.Z              # Extract
```

### File Management Tools

**df** (disk free):
```bash
df              # Show all filesystems
df -h           # Human readable
df /home        # Show specific mount
```

**diff** (compare files):
```bash
diff file1 file2    # Show differences
# <: in file1 only
# >: in file2 only
```

**find** (search filesystem):
```bash
find . -name "*.txt"           # By name
find . -size +1M               # By size
find . -mtime -7               # Modified in 7 days
find . -type f -name "*.log"   # Files ending .log
find . -exec rm {} \;          # Execute on matches
```

**touch** (create/update file):
```bash
touch newfile          # Create empty file
touch file.txt         # Update timestamp
```

---

## Quick Start

### 1. Check User Info
```bash
# Who's logged in:
w
who

# Specific user:
finger username

# Login history:
last | head -20
```

### 2. Create Symlink
```bash
mkdir -p ~/unixstuff/links
touch ~/unixstuff/testfile.txt
ln -s ~/unixstuff/testfile.txt ~/unixstuff/links/link
ls -l ~/unixstuff/links/
```

### 3. Archive Home Directory
```bash
tar -cvf home.tar ~/
ls -lh home.tar

# Compress:
gzip home.tar  # Creates home.tar.gz
```

### 4. Extract Archive
```bash
tar -xvf home.tar.gz
```

---

## Command Reference

### User Information
```bash
users               # List logged-in users
who                 # Users + terminal info
w                   # Detailed user info
finger user         # User details
id user             # User IDs
last                # Login history
last -n 20          # Last 20 entries
lastb               # Failed logins
uptime              # System uptime
```

### Links
```bash
ln -s source link      # Create symlink
ln source link         # Create hardlink
ls -l                  # Show link info
ls -i                  # Show inode numbers
whereis program        # Find program
```

### File Management
```bash
df                     # Disk space
df -h                  # Human readable
du directory           # Directory size
diff file1 file2       # Compare files
find . -name "*.txt"   # Find files
touch file             # Create/update
```

### Archiving
```bash
tar -cvf archive.tar files/        # Create tar
tar -tvf archive.tar               # List
tar -xvf archive.tar               # Extract
cpio -ov < files | > archive.cpio  # CPIO create
cpio -idv < archive.cpio           # CPIO extract
```

### Compression
```bash
gzip filename              # Compress
gzip -d filename.gz        # Decompress
compress filename          # Compress
uncompress filename.Z      # Decompress
zcat filename.gz | less    # View gzipped
```

---

## Troubleshooting

### Symlink Broken
```bash
ls -l link    # Shows: link -> /old/path (red/broken)
# Cause: Original file moved or deleted
# Fix: Recreate link or restore original
```

### tar.gz Extraction Fails
```bash
# Wrong method:
tar -xvf archive.tar.gz    # May fail

# Correct methods:
tar -xzvf archive.tar.gz   # Add -z for gzip
tar -xvf archive.tar.gz    # Usually works anyway
gunzip archive.tar.gz && tar -xvf archive.tar
```

### Disk Space Issues
```bash
# Find large files:
find . -size +100M

# Check disk usage:
du -sh *

# Compress old files:
gzip *.log
```

---

## Assessment Requirements

**Required Deliverables**:
1. Complete exercises 10.1-10.3
2. Document in logbook:
   - User information findings
   - Symlink vs hardlink comparison
   - Compression output sizes
   - Command outputs and screenshots
3. Screenshots showing:
   - User information (w, finger)
   - Created links (ls -l)
   - Compressed archives
   - Extracted contents
4. Answers to all questions

---

## Files and Structure

```
Lab10/
├── README.md (this file)
├── exercise-10.1/
│   ├── README.md
│   └── user_info.sh
├── exercise-10.2/
│   ├── README.md
│   ├── create_links.sh
│   └── test_links.sh
└── exercise-10.3/
    ├── README.md
    ├── archive_files.sh
    └── compress_archives.sh
```

---

## Key Concepts Summary

### User Management Tools
- **users/who/w**: Display logged-in users
- **finger**: Detailed user information
- **last**: Historical login records
- **lastb**: Failed login attempts

### File Linking
- **Symlink**: Reference to filename (path)
- **Hardlink**: Reference to inode (data)
- Symlinks break when original moves
- Hardlinks survive original deletion

### Archiving vs Compression
- **Archive**: Collect multiple files (tar, cpio)
- **Compress**: Reduce file size (gzip, compress)
- **Combined**: tar -z (tar + gzip), tar -Z (tar + compress)

### Backup Strategy
1. Archive files (tar/cpio)
2. Compress archive (gzip/compress)
3. Verify extraction
4. Store offsite

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
