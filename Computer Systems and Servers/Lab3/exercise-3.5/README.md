# Exercise 3.5: Optional Exercises - Group Management

## Objective
Create a group and manage group ownership to control file access for multiple users.

## Tasks

### 1. Create sysadmins Group
```bash
groupadd sysadmins
```

### 2. Add bob and smith to the Group
```bash
usermod -a -G sysadmins bob
usermod -a -G sysadmins smith
```

**Verify group membership**:
```bash
groups bob
groups smith
```

Expected output:
```
bob : bob sysadmins
smith : smith sysadmins
```

### 3. Change Group Owner of Files and Directories

Change group owner of /home/ncs and its scripts:

```bash
chgrp sysadmins /home/ncs
chgrp sysadmins /home/ncs/hello.sh
chgrp sysadmins /home/ncs/bob.sh
```

### 4. Verify Permissions

Check the updated permissions:
```bash
ls -ld /home/ncs
ls -l /home/ncs/hello.sh
ls -l /home/ncs/bob.sh
```

Example output:
```
drwxrwxr-x  sysadmins    /home/ncs
-rwxr-xr-x  root sysadmins   hello.sh
-rwxr-xr-x  bob sysadmins    bob.sh
```

### 5. Test Execution by Both Users

#### Test as bob:
```bash
su bob
cd /home/ncs
./hello.sh
./bob.sh
exit
```

#### Test as smith:
```bash
su smith
cd /home/ncs
./hello.sh
./bob.sh
exit
```

## Expected Results

### Before Group Assignment
- **bob**: Can execute hello.sh and bob.sh ✓
- **smith**: Can execute hello.sh and bob.sh ✓

### After Group Assignment (with proper permissions)
- **bob**: Can execute both scripts ✓
- **smith**: Can execute both scripts ✓
- **Group-based access**: Scripts owned by group sysadmins
- **Better security**: More granular control than 777 permissions

## Comparison: File Permissions

| Scenario | Permissions | bob | smith | Others | Security |
|----------|------------|-----|-------|--------|----------|
| Original (Exercise 3.3) | 777 (rwxrwxrwx) | ✓ | ✓ | ✓ | Poor |
| Group-based (Exercise 3.5) | 755 (rwxr-xr-x) | ✓ | ✓ | ✓ | Better |
| With group write | 775 (rwxrwxr-x) | ✓ | ✓ | ✗ | Best |

## Disable smith's Account (Optional Part 2)

Disable smith's user account without deleting:

```bash
usermod -L smith
# Or
passwd -l smith
```

**Verification**:
```bash
su smith
# Should fail with "Authentication failure"
```

**Check shadow file**:
```bash
grep smith /etc/shadow
# Should show locked password (starts with !)
```

## Key Concepts

### Groups in Linux
- **Groups**: Collections of users sharing common permissions
- **Group ID (GID)**: Unique identifier for each group
- **Primary Group**: Assigned when user is created
- **Secondary Groups**: Additional groups user can belong to

### usermod Options
| Option | Purpose |
|--------|---------|
| `-a` | Append (add to existing groups) |
| `-G` | Specify secondary groups |
| `-L` | Lock user account |

### chgrp Command
```bash
chgrp groupname filename
chgrp -R groupname directory/    # Recursive
```

## Automated Setup

Run the provided setup script:

```bash
chmod +x setup_group_management.sh
sudo ./setup_group_management.sh
```

This automates:
- Group creation
- Adding users to group
- Changing group ownership
- Setting appropriate permissions

## Files in This Exercise
- `setup_group_management.sh` - Automated group setup script
- `README.md` - This file with instructions
