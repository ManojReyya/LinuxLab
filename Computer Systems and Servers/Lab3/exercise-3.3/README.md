# Exercise 3.3: Creating a Shared Executable Script

## Objective
Create a publicly readable and writable directory with a shared bash script that can be executed by any user.

## Tasks

### 1. Create /home/ncs Directory
Create a directory with public read and write permissions:

```bash
mkdir -p /home/ncs
chmod 777 /home/ncs
```

### 2. Create hello.sh Script
Create a bash script that prints "Hello World":

```bash
cat > /home/ncs/hello.sh << 'EOF'
#!/bin/bash
echo "Hello World"
EOF
```

### 3. Make Script Executable
```bash
chmod +x /home/ncs/hello.sh
```

### 4. Execute the Script
```bash
./hello.sh
```

### 5. Record File Permissions
Document the owner, group, and permissions:

```bash
ls -ld /home/ncs
ls -l /home/ncs/hello.sh
```

## Expected Output

### Directory Listing
```
drwxrwxrwx ... ncs
-rwxr-xr-x ... hello.sh
```

### Script Execution
```
Hello World
```

## File Information to Record

After running the setup script, record:

- **Directory Owner**: (typically root)
- **Directory Group**: (typically root or wheel)
- **Directory Permissions**: 777 (drwxrwxrwx)
- **Script Owner**: (typically root)
- **Script Group**: (typically root or wheel)
- **Script Permissions**: 755 (-rwxr-xr-x) or similar

## Automated Setup

Run the provided setup script:

```bash
chmod +x setup_shared_directory.sh
sudo ./setup_shared_directory.sh
```

This creates the directory, sets proper permissions, and creates the hello.sh script.

## Files in This Exercise
- `setup_shared_directory.sh` - Automated directory and script setup
- `hello.sh` - The shared executable script
- `README.md` - This file with instructions
