# Exercise 10.3: File Compression and Backup

## Objective
Archive and compress files using multiple UNIX tools.

## Archive with TAR

### Create Archive
```bash
tar -cvf archive.tar directory/
# -c: create
# -v: verbose (show filenames)
# -f: file (next argument is filename)
```

### List Archive Contents
```bash
tar -tvf archive.tar
# -t: list
# -v: verbose
# -f: file
```

### Extract Archive
```bash
tar -xvf archive.tar
# -x: extract
# -v: verbose
# -f: file
```

## Archive with CPIO

### Create Archive
```bash
find . -print -depth | cpio -ov -H tar > archive.tar
# find: locate all files
# -depth: process directories after contents
# cpio -o: output (create)
# cpio -v: verbose
# cpio -H tar: tar format
```

### List Archive Contents
```bash
cpio -tv < archive.tar
# -t: list
# -v: verbose
```

### Extract Archive
```bash
cpio -idv < archive.tar
# -i: input (extract)
# -d: create directories
# -v: verbose
```

## Compress Files

### With gzip
```bash
gzip filename           # Creates filename.gz
gzip -d filename.gz     # Decompress
gunzip filename.gz      # Shorthand for gzip -d
zcat filename.gz | less # View without decompressing
```

### With compress
```bash
compress filename       # Creates filename.Z
compress -d filename.Z  # Decompress
uncompress filename.Z   # Shorthand
```

## Combined: Archive + Compress

### Using tar + gzip
```bash
# Create both in one step:
tar -cvzf archive.tar.gz directory/
# -z: compress with gzip

# Extract:
tar -xvzf archive.tar.gz
# Detects and decompresses automatically
```

### Using tar + compress
```bash
# Create:
tar -cvZf archive.tar.Z directory/
# -Z: compress with compress

# Extract:
tar -xvZf archive.tar.Z
```

## Exercise Tasks

### 1. Archive Home Directory with TAR

```bash
# Create tar archive:
cd ~
tar -cvf home.tar ~

# Or just home contents:
tar -cvf home.tar .

# List contents:
tar -tvf home.tar | head -20

# Check size:
ls -lh home.tar
```

### 2. Archive with CPIO

```bash
# Create cpio archive:
find . -print -depth | cpio -ov -H tar > home.cpio

# List contents:
cpio -tv < home.cpio | head -20

# Check size:
ls -lh home.cpio
```

### 3. Compress Archives

#### Compress tar archive with gzip:
```bash
gzip home.tar
# Creates: home.tar.gz
# Removes original: home.tar

# Check size:
ls -lh home.tar.gz
# Should be much smaller than home.tar
```

#### Compress cpio archive with compress:
```bash
compress home.cpio
# Creates: home.cpio.Z
# Removes original: home.cpio

# Check size:
ls -lh home.cpio.Z
```

### 4. Extract Archives

#### Extract gzipped tar:
```bash
# Create test directory:
mkdir test1
cd test1

# Extract:
tar -xvzf ../home.tar.gz

# Verify contents:
ls -la
```

#### Extract compressed cpio:
```bash
# Create test directory:
mkdir test2
cd test2

# Extract:
uncompress ../home.cpio.Z
cpio -idv < ../home.cpio

# Or in one step:
zcat ../home.cpio.Z | cpio -idv

# Verify contents:
ls -la
```

## Comparison of Compression

### Size Differences

Example results:
```
Original directory:   25 MB

home.tar (uncompressed):     25.0 MB
home.tar.gz (gzipped):       8.5 MB (34% of original)
home.tar.Z (compressed):     9.2 MB (37% of original)

home.cpio (uncompressed):    25.2 MB
home.cpio.Z (compressed):    9.5 MB (38% of original)
```

### Compression Ratio
```bash
# Calculate compression:
original_size=$(du -sb . | cut -f1)
compressed_size=$(ls -l archive.tar.gz | awk '{print $5}')
ratio=$(echo "scale=2; $compressed_size * 100 / $original_size" | bc)
echo "Compression: ${ratio}%"
```

## Backup Strategy

### Simple Backup Procedure

```bash
#!/bin/bash
# Backup home directory

BACKUP_DIR="/backups"
DATE=$(date +%Y%m%d_%H%M%S)
ARCHIVE="home_backup_${DATE}.tar.gz"

echo "Creating backup: $ARCHIVE"
tar -czf "$BACKUP_DIR/$ARCHIVE" ~/

echo "Backup complete"
ls -lh "$BACKUP_DIR/$ARCHIVE"

# Verify backup:
echo "Verifying backup..."
tar -tzf "$BACKUP_DIR/$ARCHIVE" | head -10
```

### Restore from Backup

```bash
#!/bin/bash
# Restore from backup

BACKUP="$1"
RESTORE_DIR="${2:-.}"

if [ ! -f "$BACKUP" ]; then
  echo "Backup file not found: $BACKUP"
  exit 1
fi

echo "Restoring from: $BACKUP"
echo "To directory: $RESTORE_DIR"

tar -xzf "$BACKUP" -C "$RESTORE_DIR"

echo "Restore complete"
```

## Useful Commands

### File Management
```bash
df                      # Disk space available
df -h                   # Human readable

du directory            # Directory size
du -sh directory        # Summary, human readable

diff archive1 archive2  # Compare archives (list only)

find . -size +10M       # Find files > 10MB
```

### Archive Information
```bash
tar -tzf archive.tar.gz | wc -l     # Count files in archive
tar -tzf archive.tar.gz | head -20  # Preview contents
cpio -tv < archive.cpio | tail -20  # Last 20 files
```

### Testing Archives
```bash
# Test tar integrity:
tar -tzf archive.tar.gz > /dev/null && echo "OK" || echo "CORRUPTED"

# Test extraction to temp:
tar -tzf archive.tar.gz | tar -tzf archive.tar.gz > /dev/null
```

## Summary Table

| Tool | Create | List | Extract | Compressed |
|------|--------|------|---------|-----------|
| **tar** | tar -cvf | tar -tvf | tar -xvf | .tar |
| **tar+gzip** | tar -cvzf | tar -tzf | tar -xvzf | .tar.gz |
| **tar+compress** | tar -cvZf | tar -tZf | tar -xvZf | .tar.Z |
| **cpio** | find \| cpio -ov | cpio -tv | cpio -idv | .cpio |
| **gzip** | gzip | zcat | gzip -d | .gz |
| **compress** | compress | zcat | uncompress | .Z |

## Key Differences

### Archive vs Compression
- **Archive**: Combines multiple files into one (tar, cpio)
- **Compress**: Reduces file size (gzip, compress)
- **Combined**: tar -z (archive + compress in one)

### TAR vs CPIO
- **TAR**: Simpler, more common, preserves permissions
- **CPIO**: More flexible, better for pipes, older standard

### gzip vs compress
- **gzip**: Better compression, more common, standard
- **compress**: Older, larger output, less compression

## Assessment Questions

1. What files did you archive?
2. What was the compression ratio?
3. Explain difference between tar and cpio
4. Why use both archiving and compression?
5. Could you restore the archive successfully?
