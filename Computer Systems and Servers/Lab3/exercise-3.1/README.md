# Exercise 3.1: Creating an Executable Bash Script

## Objective
Create and execute a simple bash script to understand file permissions and script execution.

## Tasks

### 1. Create test.sh
A basic bash script that clears the screen and prints "Hello World".

**File**: `test.sh`
**Contents**:
```bash
#!/bin/bash
clear
echo "Hello World"
```

### 2. Make the Script Executable
```bash
chmod +x test.sh
```

Or with octal notation:
```bash
chmod 755 test.sh
```

### 3. Execute the Script
```bash
./test.sh
```

## Questions to Answer

### Why is chmod 777 a bad idea?

**Answer**: Giving 777 (read, write, execute for all users) permissions to a file is dangerous because:

1. **Security Risk**: Anyone on the system can modify the script, potentially injecting malicious code
2. **Privilege Escalation**: If a privileged user runs a 777 script, attackers can exploit it
3. **Unintended Modifications**: Non-owner users can accidentally or intentionally corrupt the script
4. **Compliance**: Violates security best practices and organizational policies
5. **Best Practice**: Use minimal necessary permissions:
   - **755** (rwxr-xr-x): Owner executes, others can read and execute but not modify
   - **700** (rwx------): Only owner can access

## Expected Output
```
Hello World
```

## Files in This Exercise
- `test.sh` - The executable bash script
- `README.md` - This file with instructions and answers
