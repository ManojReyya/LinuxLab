# Exercise 10.2: Symbolic and Hard Links

## Objective
Create and understand the differences between symbolic and hard links.

## Symbolic Links (Symlinks)

### Create
```bash
ln -s /path/to/original /path/to/symlink
```

### Characteristics
- **Like**: Windows shortcut or Mac alias
- **Points to**: Filename (path)
- **Size**: Small (just stores path)
- **Break if**: Original is moved or deleted
- **Works on**: Files and directories

### Display
```bash
ls -l /bin/mail
# Output: lrwxrwxrwx 1 root root 10 Dec 4 10:30 /bin/mail -> /usr/bin/mailx
# Note the -> showing link target
```

## Hard Links

### Create
```bash
ln /path/to/original /path/to/link
```

### Characteristics
- **Like**: Two names for same file
- **Points to**: Data (inode)
- **Size**: Same as original
- **Break if**: Nothing (survives deletion)
- **Works on**: Files only (usually)

### Display
```bash
ls -i file1 file2
# Same inode number = hardlink

ls -l file1 file2
# Same size, same link count
```

## Exercise Tasks

### 1. Create File and Symlink

```bash
mkdir -p ~/unixstuff/links
echo "test content" > ~/unixstuff/extra_file
ln -s ~/unixstuff/extra_file ~/unixstuff/links/extra_file_link

# Verify:
ls -l ~/unixstuff/links/
# Should show: extra_file_link -> ~/unixstuff/extra_file
```

### 2. Edit Original, View Through Symlink

```bash
# Edit original:
echo "added content" >> ~/unixstuff/extra_file

# View through symlink:
cat ~/unixstuff/links/extra_file_link
# You should see both original and added content
```

**Result**: Changes visible immediately through symlink

### 3. Move Original File

```bash
# Move to backups:
mkdir -p ~/unixstuff/backups
mv ~/unixstuff/extra_file ~/unixstuff/backups/extra_file

# Try to read through symlink:
cat ~/unixstuff/links/extra_file_link
# Error: No such file or directory

# Check symlink:
ls -l ~/unixstuff/links/
# Shows: extra_file_link -> ~/unixstuff/extra_file (in red, broken)
```

**Result**: Symlink breaks because it points to filename, not data

### 3b. Move Original Back

```bash
mv ~/unixstuff/backups/extra_file ~/unixstuff/extra_file

# Check symlink again:
cat ~/unixstuff/links/extra_file_link
# Works again!
```

**Result**: Symlink works again because file is back in original location

### 4. Delete Symlink

```bash
rm ~/unixstuff/links/extra_file_link

# Check original:
cat ~/unixstuff/extra_file
# Still exists and unchanged
```

**Result**: Deleting symlink doesn't affect original

### 5. Delete Original with Symlink

```bash
# Recreate symlink:
ln -s ~/unixstuff/extra_file ~/unixstuff/links/extra_file_link

# Delete original:
rm ~/unixstuff/extra_file

# Check symlink:
ls -l ~/unixstuff/links/
# Shows broken link (red)

cat ~/unixstuff/links/extra_file_link
# Error: No such file or directory
```

**Result**: Symlink becomes broken when original is deleted

---

## Now Repeat with Hard Links

Repeat exercises 1-5 but use `ln` without `-s`:

### 1. Create File and Hardlink

```bash
rm ~/unixstuff/links/extra_file_link  # Clean up
echo "test content" > ~/unixstuff/extra_file
ln ~/unixstuff/extra_file ~/unixstuff/links/extra_file_link

# Verify:
ls -i ~/unixstuff/extra_file ~/unixstuff/links/extra_file_link
# Same inode number
```

### 2. Edit Original, View Through Hardlink

```bash
echo "added content" >> ~/unixstuff/extra_file

cat ~/unixstuff/links/extra_file_link
# Same content (because same data)
```

### 3. Move Original File

```bash
mv ~/unixstuff/extra_file ~/unixstuff/backups/extra_file

# Read through hardlink:
cat ~/unixstuff/links/extra_file_link
# Still works! (hardlink points to data, not filename)

ls -i ~/unixstuff/links/extra_file_link ~/unixstuff/backups/extra_file
# Same inode number
```

### 4. Delete Hardlink

```bash
rm ~/unixstuff/links/extra_file_link

# Check original:
cat ~/unixstuff/backups/extra_file
# Still exists
```

### 5. Delete Original with Hardlink

```bash
# Recreate:
ln ~/unixstuff/backups/extra_file ~/unixstuff/links/extra_file_link

# Delete original:
rm ~/unixstuff/backups/extra_file

# Check hardlink:
cat ~/unixstuff/links/extra_file_link
# Still works! Data still exists

ls -l ~/unixstuff/links/extra_file_link
# Shows size, data is accessible
```

---

## Comparison Summary

| Aspect | Symlink | Hardlink |
|--------|---------|----------|
| **Concept** | Pointer to filename | Pointer to inode/data |
| **Break on move** | Yes | No |
| **Break on delete** | Yes (if target deleted) | No |
| **Cross filesystem** | Yes | No |
| **Directories** | Can link | Cannot (usually) |
| **Display** | Shows -> | Identical files |
| **Storage** | Filename string | Inode reference |
| **Use case** | External links, shortcuts | Backups, duplicates |

---

## Practical Examples

### Use Symlinks For
```bash
# Keep multiple versions:
ln -s /usr/bin/python2 python
ln -s /usr/bin/python3 python3

# Create shortcuts:
ln -s /long/path/to/directory shortcut

# Link configuration:
ln -s /etc/config.live /etc/config
```

### Use Hardlinks For
```bash
# Backup strategy:
ln original backup

# Multiple names for same file:
ln master.txt document.txt

# Save disk space (same inode = same data)
```

---

## Key Takeaways

**Symlinks**:
- Like shortcuts
- Break if target moves
- Can link anything
- Useful for flexibility

**Hardlinks**:
- Direct data references
- Survive target deletion
- Files only
- Useful for backups
