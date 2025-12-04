# Lab 9: Network Traffic Analysis

## Overview
This lab teaches network administration using shell scripting, including network interface configuration, DNS lookup, routing, and discovering live hosts on a network.

## Learning Objectives
By completing this lab, you will be able to:
- Understand UNIX commands involving regular expressions and redirection
- Display and extract network interface information
- Perform DNS lookups and hostname resolution
- View and configure routing tables
- Use shell scripting to discover active hosts on a network
- Spoof MAC addresses (advanced)

## Prerequisites
- Completed: Labs 3-6
- Understanding of TCP/IP networking
- Shell scripting experience
- Network connectivity

---

## Lab Structure

### Network Interfaces
Display and configure network interface information.

**Commands**:
```bash
ifconfig                    # Show all interfaces
ifconfig eth0               # Show specific interface
ifconfig | cut -c-10 | tr -d ' ' | tr -s '\n'  # List interface names
```

**Extract IP Address**:
```bash
ifconfig eth0 | egrep -o "inet addr:[^ ]*" | grep -o "[0-9.]*"
```

### DNS Lookup
Resolve domain names to IP addresses.

**Commands**:
```bash
host google.com             # Show DNS info
nslookup google.com         # Query DNS server
host -t MX example.com      # Look up mail servers
```

**Add Local Entry**:
```bash
echo "192.168.0.9 backupserver" >> /etc/hosts
```

### Routing Table
Display network routing information.

**Commands**:
```bash
route                       # Show routing table
route -n                    # Numerical format
route add default gw 192.168.0.1 eth0  # Set default gateway
```

### Network Discovery Script
Find all active hosts on a network.

```bash
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  ping $ip -c 2 &> /dev/null
  if [ $? -eq 0 ]; then
    echo $ip is alive
  fi
done
```

**Explanation**:
- **for loop**: Iterate through IP range
- **{1..255}**: Brace expansion (1 to 255)
- **ping -c 2**: Send 2 packets
- **&> /dev/null**: Discard all output
- **$?**: Exit status (0=success)

---

## [Exercise 9.1: Network Discovery](exercise-9.1/)
**Duration**: ~20 minutes

Create and run a bash script to find active machines on network.

**Key Concepts**:
- For loops in bash
- Brace expansion {start..end}
- ping command and exit status
- Background process control
- Redirection (&> /dev/null)

**Tasks**:
1. Create ping.sh script
2. Find IP range for your network
3. Run script and identify active hosts
4. Stop with Ctrl+Z
5. Document findings

---

## Quick Start

### 1. Check Network Interfaces
```bash
ifconfig
# OR:
ifconfig | cut -c-10 | tr -d ' ' | tr -s '\n'
```

### 2. Extract Your IP
```bash
ifconfig eth0 | egrep -o "inet addr:[^ ]*" | grep -o "[0-9.]*"
# Shows: 192.168.0.82
```

### 3. Find Network Range
```bash
# If IP is 192.168.0.82, network is 192.168.0.{1..255}
# For 10.0.1.50, network is 10.0.1.{1..255}
```

### 4. Create Discovery Script
```bash
cat > ping.sh << 'EOF'
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  ping $ip -c 2 &> /dev/null
  if [ $? -eq 0 ]; then
    echo $ip is alive
  fi
done
EOF

chmod +x ping.sh
```

### 5. Run Script
```bash
./ping.sh
# Press Ctrl+Z to stop
```

### 6. Check DNS
```bash
host 192.168.0.1          # Reverse DNS
nslookup 192.168.0.1      # Query server
```

### 7. View Routing
```bash
route                     # Show routes
route -n                  # Numerical
netstat -rn               # Alternative
```

---

## Command Reference

### Interface Commands
```bash
ifconfig                  # Show all interfaces
ifconfig eth0             # Show eth0
ifconfig eth0 192.168.0.100 up  # Configure IP
ifconfig eth0 down        # Disable interface
```

### IP Extraction
```bash
# Extract IP:
ifconfig eth0 | egrep -o "inet addr:[^ ]*" | grep -o "[0-9.]*"

# Extract MAC:
ifconfig eth0 | grep "HWaddr" | awk '{print $NF}'
```

### DNS Commands
```bash
host example.com          # Simple lookup
nslookup example.com      # Query resolver
dig example.com           # Detailed query
host -t MX example.com    # Mail server
host -t NS example.com    # Name server
```

### Routing Commands
```bash
route                     # Show routes
route -n                  # Numerical
netstat -rn               # Alternative
route add 192.168.1.0 gw 192.168.0.1 netmask 255.255.255.0
route del 192.168.1.0 gw 192.168.0.1 netmask 255.255.255.0
route add default gw 192.168.0.1
```

### Network Discovery
```bash
ping host                 # Test connectivity
ping -c 2 host           # Limit packets
arping 192.168.0.1       # ARP ping
nmap 192.168.0.0/24      # Network scan
arp -a                   # Show ARP table
```

---

## Troubleshooting

### Script Runs Slowly
- Each ping waits for timeout
- 255 IPs × 2 seconds = 8+ minutes
- **Solution**: Run pings in background with `&`

### Improved Script with Backgrounding
```bash
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  (ping $ip -c 1 &> /dev/null && echo $ip is alive) &
done
wait
```

### No Network Interface
```bash
# Check available:
ifconfig -a

# If eth0 not found:
# May be using wlan0, eno1, or other names
# Adjust commands accordingly
```

### DNS Not Resolving
```bash
# Check resolver:
cat /etc/resolv.conf

# Check /etc/hosts:
cat /etc/hosts

# Test:
nslookup 8.8.8.8
```

---

## Assessment Requirements

**Required Deliverables**:
1. Complete Exercise 9.1
2. Document in logbook:
   - Network interface information
   - IP extraction commands
   - Active hosts found on network
   - Routing table contents
   - DNS lookup examples
3. Screenshots showing:
   - ifconfig output
   - ping.sh script execution
   - Active hosts list
   - route command output
4. Answers to exercises

---

## Files and Structure

```
Lab9/
├── README.md (this file)
└── exercise-9.1/
    ├── README.md
    ├── ping.sh
    ├── network_scan.sh
    └── network_info.sh
```

---

## Advanced Topics

### MAC Address Spoofing
```bash
# View current MAC:
ifconfig eth0 | grep HWaddr

# Spoof MAC (requires bringing interface down):
ifconfig eth0 down
ifconfig eth0 hw ether 00:11:22:33:44:55
ifconfig eth0 up

# Verify:
ifconfig eth0 | grep HWaddr
```

### Parallel Scanning
```bash
#!/bin/bash
for ip in 192.168.0.{1..255}; do
  (
    if ping -c 1 $ip &>/dev/null; then
      echo "$ip is alive"
    fi
  ) &
  [ $(jobs -r -p | wc -l) -ge 50 ] && wait
done
wait
```

### Performance Optimization
- Use `fping`: Fast parallel pinging
- Use `nmap`: Network mapping
- Limit to needed range instead of 0-255
- Reduce ping timeout: `ping -w 500`

---

**Module**: MOD002712 - Linux Systems and Shell Scripting  
**Institution**: Anglia Ruskin University
