# Exercise 3.4: Accessing Files from Different User Accounts

## Objective
Understand how file permissions affect access for different users on the system. Test accessing shared scripts as different users (bob and smith).

## Part A: Testing as User bob

### Steps

1. **Switch to bob account**:
   ```bash
   su bob
   # Enter password: bob
   ```

2. **Navigate to /home/ncs**:
   ```bash
   cd /home/ncs
   ls -la
   ```

3. **Execute hello.sh**:
   ```bash
   ./hello.sh
   ```

4. **Create bob.sh in /home/ncs**:
   ```bash
   cat > bob.sh << 'EOF'
   #!/bin/bash
   echo "Hello this is Bob"
   EOF
   chmod +x bob.sh
   ```

5. **Execute bob.sh**:
   ```bash
   ./bob.sh
   ```

### Expected Results

| Action | Result | Reason |
|--------|--------|--------|
| Navigate to /home/ncs | SUCCESS | Directory has 777 permissions |
| Execute hello.sh | SUCCESS | Script is executable and readable |
| Create bob.sh | SUCCESS | Directory allows write access (777) |
| Execute bob.sh | SUCCESS | bob created the script with execute permission |

## Part B: Testing as User smith

### Steps

1. **Switch to smith account**:
   ```bash
   su smith
   # Enter password: smith
   ```

2. **Navigate to /home/ncs**:
   ```bash
   cd /home/ncs
   ls -la
   ```

3. **Execute hello.sh**:
   ```bash
   ./hello.sh
   ```

4. **Execute bob.sh**:
   ```bash
   ./bob.sh
   ```

### Expected Results

| Action | Result | Reason |
|--------|--------|--------|
| Navigate to /home/ncs | SUCCESS | Directory has 777 permissions |
| List directory | SUCCESS | Both scripts are visible |
| Execute hello.sh | SUCCESS | Script is executable by all |
| Execute bob.sh | SUCCESS | Script is executable by all (bob made it executable) |

## Key Concepts

### File Permission Hierarchy
- **Owner Permissions** (first 3 bits): rwx for file owner
- **Group Permissions** (middle 3 bits): rwx for group members
- **Other Permissions** (last 3 bits): rwx for all other users

### Directory Permissions
- **r (read)**: List directory contents
- **w (write)**: Create/delete files in directory
- **x (execute)**: Enter/traverse the directory

### Script Execution Requirements
- Script must have **read** permission to be executed
- Script must have **execute (x)** permission
- Parent directory must have **execute (x)** permission

## Summary of Observations

### bob as User
- Can read, write, and execute in /home/ncs (owns bob.sh)
- Can execute hello.sh (owned by root)
- Created bob.sh with owner = bob, group = bob

### smith as User
- Can read and execute in /home/ncs (directory open to all)
- Can execute both hello.sh and bob.sh
- Cannot modify bob.sh (owned by bob)
- Cannot delete bob.sh (owned by bob, but can modify directory)

## Files in This Exercise
- `bob.sh` - Bob's greeting script
- `README.md` - This file with instructions and expected results
