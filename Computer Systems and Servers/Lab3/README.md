# Lab 3: Linux Systems and Shell Scripting

## Overview
This lab introduces fundamental Linux system administration concepts including shell scripting, user management, and file permissions.

## Learning Objectives
By completing this lab, you will be able to:
- Navigate the UNIX file system
- Create and execute UNIX shell scripts
- Create and manage new UNIX users and groups
- Modify file and directory permissions and ownerships
- Understand permission models and security implications

## Prerequisites
- Completed: Linux Tutorials (Basic Linux, vi and File permissions)
- Logged in as root on Slackware machine

## Lab Structure

### [Exercise 3.1: Creating an Executable Bash Script](exercise-3.1/)
**Duration**: ~10 minutes

Learn to create, make executable, and run bash scripts. Understand why certain file permissions (like 777) are security risks.

**Key Concepts**:
- Script creation with shebang (#!)
- File permissions with chmod
- Execution vs. modification permissions
- Security implications of overly permissive access

**Files**:
- `test.sh` - Simple Hello World script
- `README.md` - Detailed instructions and explanations

---

### [Exercise 3.2: Creating New Users](exercise-3.2/)
**Duration**: ~15 minutes

Create user accounts on the system and set their passwords. This is the foundation for later user-based exercises.

**Key Concepts**:
- User creation with useradd
- Home directory setup with mkdir
- Ownership changes with chown/chgrp
- Password management with passwd
- User verification with id and finger

**Commands Used**:
```bash
useradd -d /home/username username
mkdir /home/username
chown username:username /home/username
passwd username
```

**Files**:
- `create_users.sh` - Automated user creation script
- `README.md` - Instructions and command reference

---

### [Exercise 3.3: Creating a Shared Executable Script](exercise-3.3/)
**Duration**: ~10 minutes

Create a publicly accessible directory with a shared script that any user can execute.

**Key Concepts**:
- Directory creation and permissions
- Public read/write/execute permissions (777)
- Shared script creation
- Recording file permissions and ownership

**Tasks**:
1. Create /home/ncs with 777 permissions
2. Create hello.sh script in the directory
3. Make script executable
4. Record and document permissions

**Files**:
- `hello.sh` - Shared Hello World script
- `setup_shared_directory.sh` - Automated setup
- `README.md` - Instructions and documentation

---

### [Exercise 3.4: Accessing Files from Different User Accounts](exercise-3.4/)
**Duration**: ~20 minutes

Test how file permissions affect access for different users (bob and smith). Verify that all users can access the shared directory and scripts.

**Key Concepts**:
- Permission levels: owner, group, other
- Reading vs. executing vs. writing
- File ownership and group membership
- Practical access control scenarios

**Tests**:
- Navigate to /home/ncs as bob ✓
- Execute hello.sh as bob ✓
- Create bob.sh as bob ✓
- Execute both scripts as smith ✓

**Files**:
- `bob.sh` - Bob's greeting script
- `README.md` - Instructions and results tables

---

### [Exercise 3.5: Optional Exercises - Group Management](exercise-3.5/)
**Duration**: ~15 minutes

Create a group and manage group-based access control. This provides more granular security than 777 permissions.

**Key Concepts**:
- Group creation with groupadd
- Adding users to groups with usermod
- Group-based permissions with chgrp
- Disabling user accounts with usermod -L

**Tasks**:
1. Create sysadmins group
2. Add bob and smith to sysadmins
3. Change group ownership of /home/ncs and scripts
4. Verify both users can still access files
5. (Optional) Disable smith's account

**Files**:
- `setup_group_management.sh` - Automated group setup
- `README.md` - Detailed instructions and concepts

---

## Quick Start

### Run All Setup Scripts (as root):

```bash
cd Lab3

# Exercise 3.2: Create users
chmod +x exercise-3.2/create_users.sh
./exercise-3.2/create_users.sh

# Exercise 3.3: Create shared directory
chmod +x exercise-3.3/setup_shared_directory.sh
./exercise-3.3/setup_shared_directory.sh

# Exercise 3.5: Setup group management (optional)
chmod +x exercise-3.5/setup_group_management.sh
./exercise-3.5/setup_group_management.sh
```

### Test as Different Users:

```bash
# Test as bob
su bob
cd /home/ncs
./hello.sh
./bob.sh
exit

# Test as smith
su smith
cd /home/ncs
./hello.sh
./bob.sh
exit
```

## Command Reference

### User Management
```bash
useradd -d /home/user user          # Create user
passwd username                      # Set password
id username                          # Show user info
finger username                      # Display user details
su username                          # Switch user
exit                                 # Return to previous user
```

### File & Directory Permissions
```bash
chmod 755 filename                   # rwxr-xr-x (owner full, others read/execute)
chmod 777 filename                   # rwxrwxrwx (all users full access)
chown username filename              # Change owner
chgrp groupname filename             # Change group
ls -l filename                       # Show permissions
stat filename                        # Detailed file info
```

### Group Management
```bash
groupadd groupname                   # Create group
usermod -a -G groupname username     # Add user to group
groups username                      # Show user's groups
chgrp groupname filename             # Change file group
```

## Key Security Lessons

### ❌ DON'T: Use 777 Permissions
- Allows anyone to read, write, and execute
- Risk of accidental file corruption
- Security vulnerability if privilege escalation occurs
- Violates principle of least privilege

### ✓ DO: Use Appropriate Permissions
- **755** (rwxr-xr-x): Owner has full control, others can read/execute
- **700** (rwx------): Only owner can access (most restrictive)
- **644** (rw-r--r--): Owner can write, others can only read (files)
- **Group-based access**: More granular than 777, better than open access

### ✓ DO: Use Groups for Shared Access
- Create groups for team/department access
- Add users to groups
- Set group ownership and permissions
- Cleaner than 777, more secure, easier to manage

## Assessment Requirements

This lab is **assessed**. You must:
1. Complete all exercises (3.1-3.4 are required, 3.5 is optional)
2. Document your work in your logbook
3. Include screenshots of key steps
4. Answer all questions posed in each exercise
5. Explain your understanding of permissions and user management

## Troubleshooting

### Users Won't Create
- Check you're running as root: `whoami`
- Check directory doesn't already exist: `ls /home/username`
- Verify disk space: `df -h`

### Can't Execute Scripts
- Check executable bit: `ls -l hello.sh`
- Set with: `chmod +x hello.sh`
- Check directory permissions allow access: `ls -ld /home/ncs`

### Permission Denied Errors
- Wrong user: `whoami` to check current user
- Wrong directory: `pwd` to check location
- Wrong permissions: `ls -l` to view permissions

## Files and Structure

```
Lab3/
├── README.md (this file)
├── exercise-3.1/
│   ├── test.sh
│   └── README.md
├── exercise-3.2/
│   ├── create_users.sh
│   └── README.md
├── exercise-3.3/
│   ├── hello.sh
│   ├── setup_shared_directory.sh
│   └── README.md
├── exercise-3.4/
│   ├── bob.sh
│   └── README.md
└── exercise-3.5/
    ├── setup_group_management.sh
    └── README.md
```

## Next Steps

After completing Lab 3:
- Proceed to [Lab 4: Daemons and Processes](../Lab4/)
- Ensure bob user account is properly created
- Understand process management concepts

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
