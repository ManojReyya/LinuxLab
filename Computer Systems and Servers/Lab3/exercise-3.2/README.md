# Exercise 3.2: Creating New Users

## Objective
Create two new user accounts with specified usernames and passwords on a Linux system.

## Tasks

### Create Two User Accounts

Create the following users with their respective passwords:
- **Username**: bob, **Password**: bob
- **Username**: smith, **Password**: smith

## Manual Steps

### For User bob:
```bash
useradd -d /home/bob bob
mkdir /home/bob
chown bob /home/bob
chgrp bob /home/bob
passwd bob    # Then enter password: bob
```

### For User smith:
```bash
useradd -d /home/smith smith
mkdir /home/smith
chown smith /home/smith
chgrp smith /home/smith
passwd smith  # Then enter password: smith
```

## Automated Script

Use the provided `create_users.sh` script to automate this process:

```bash
chmod +x create_users.sh
sudo ./create_users.sh
```

**Note**: This script runs all commands automatically and sets both user passwords.

## Command Explanations

| Command | Purpose |
|---------|---------|
| `useradd -d /home/bob bob` | Create user bob with home directory /home/bob |
| `mkdir /home/bob` | Create the home directory |
| `chown bob /home/bob` | Change owner to bob |
| `chgrp bob /home/bob` | Change group to bob |
| `chown bob:bob /home/bob` | Change both owner and group (shorthand) |
| `passwd bob` | Set password for bob (interactive) |
| `echo "bob:bob" \| chpasswd` | Set password non-interactively |

## Verification

Check if users were created successfully:

```bash
id bob
id smith
finger bob
finger smith
```

Expected output shows user IDs and group information.

## Files in This Exercise
- `create_users.sh` - Automated user creation script
- `README.md` - This file with instructions
