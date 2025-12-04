# Exercise 9.1: Network Host Discovery

## Objective
Create and execute a bash script to discover all active hosts on a network using ping.

## Script Explanation

### Basic Script
```bash
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  ping $ip -c 2 &> /dev/null
  if [ $? -eq 0 ]; then
    echo $ip is alive
  fi
done
```

### Breaking It Down

#### For Loop
```bash
for ip in 192.168.0.{1..255}; do
  # Iterates through: 192.168.0.1, 192.168.0.2, ... 192.168.0.255
```

#### Brace Expansion
```bash
{1..255}
# Expands to: 1 2 3 4 ... 255
# Only available in bash, not sh
```

#### Ping Command
```bash
ping $ip -c 2 &> /dev/null
# -c 2:  Send 2 ICMP packets
# &>:    Redirect both stdout and stderr
# /dev/null: Discard all output
```

#### Exit Status
```bash
if [ $? -eq 0 ]; then
  # $? = Exit status of previous command
  # 0 = Success (host responded)
  # non-zero = Failure (host not responding)
```

## Finding Your Network Range

### Step 1: Find Your IP Address
```bash
ifconfig eth0
# Or:
ifconfig | grep "inet addr" | head -1
```

**Example output**: `inet addr:192.168.0.82`

### Step 2: Determine Network Range
- **If IP is 192.168.0.82**:
  - Network: `192.168.0.{1..255}`
- **If IP is 10.0.1.50**:
  - Network: `10.0.1.{1..255}`
- **If IP is 172.16.5.100**:
  - Network: `172.16.5.{1..255}`

### Step 3: Identify Subnet Mask
```bash
ifconfig eth0 | grep Mask
# Example: Mask:255.255.252.0
```

**Important**: The /24 network (255.255.255.0) is most common for local networks.

## Creating the Script

```bash
cat > ping.sh << 'EOF'
#!/bin/bash
# Change 192.168.0 to your network
for ip in 192.168.0.{1..255}; do
  ping $ip -c 2 &> /dev/null
  if [ $? -eq 0 ]; then
    echo $ip is alive
  fi
done
EOF

chmod +x ping.sh
```

## Running the Script

```bash
./ping.sh
# Will take several minutes (5-10 typically)
# Press Ctrl+Z to stop
```

## Expected Output

```
192.168.0.1 is alive
192.168.0.4 is alive
192.168.0.50 is alive
192.168.0.82 is alive
192.168.0.254 is alive
```

## Optimization: Faster Scanning

### Problem
- Each ping waits for timeout if host is down
- 255 hosts × 2-3 seconds = 8+ minutes

### Solution: Background Processes

```bash
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  (
    ping $ip -c 1 &>/dev/null && echo "$ip is alive"
  ) &
  # Limit concurrent processes:
  [ $(jobs -r -p | wc -l) -ge 50 ] && wait
done
wait
```

**Result**: Completes in 5-30 seconds instead of 10 minutes!

## Alternative Tools

### fping (Fast Ping)
```bash
# Faster parallel pinging
fping -a -g 192.168.0.0/24

# Or:
fping -a -g 192.168.0.1 192.168.0.255
```

### nmap (Network Mapper)
```bash
# Scan network for hosts
nmap -sn 192.168.0.0/24

# Only show up hosts:
nmap -sn 192.168.0.0/24 | grep "Nmap scan"
```

## Analysis Questions

1. **How many hosts responded?**
   - Count the output lines

2. **What are the IP addresses?**
   - Document each responding host

3. **Identify the hosts**:
   ```bash
   # Try to identify each:
   host 192.168.0.1
   nslookup 192.168.0.1
   ```

4. **Compare to arp**:
   ```bash
   # Show ARP cache (recently seen hosts):
   arp -a
   ```

## Troubleshooting

### Script Does Nothing
```bash
# Check if network range is correct:
echo 192.168.0.{1..3}

# Should output: 192.168.0.1 192.168.0.2 192.168.0.3
```

### Very Slow
```bash
# Normal - each ping waits for timeout
# Use background version above for speed
```

### No Hosts Found
```bash
# Check your own connectivity first:
ping localhost
ping 127.0.0.1

# Ping gateway/router:
route                   # Find gateway
ping 192.168.0.1        # Ping gateway
```

## Summary

**Key Concepts**:
- Brace expansion for IP range
- Ping for host discovery
- Background processes for speed
- Exit status checking ($?)
- Redirection (/dev/null)

**Real-world Uses**:
- Network inventory
- Finding active devices
- Network monitoring
- Automated configuration
- Troubleshooting connectivity
