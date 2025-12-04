# Exercise 5.2: Samba and Port Scanning

## Objective
Identify which ports are used by Samba daemons using nmap port scanning.

## Background

### Samba Ports
Samba (SMB/CIFS protocol) uses specific TCP and UDP ports to provide file sharing and printer services.

### Samba Daemons
- **smbd**: Samba file and print server
- **nmbd**: NetBIOS name service (browsing support)

## Samba Port Reference

### Main Samba Ports

| Port | Protocol | Service | Purpose |
|------|----------|---------|---------|
| **139** | TCP | NetBIOS (name service) | Legacy SMB over NetBIOS |
| **445** | TCP | SMB Direct | Modern SMB (Windows 2000+) |
| **137** | UDP | NetBIOS Name Service | Computer name resolution |
| **138** | UDP | NetBIOS Datagram | Datagram service |

### Port Details

#### Port 139 (NetBIOS)
- **Protocol**: TCP
- **Service**: NetBIOS Session Service
- **Used by**: smbd daemon
- **Purpose**: File sharing over legacy NetBIOS
- **Client**: Windows (all versions)

#### Port 445 (SMB Direct)
- **Protocol**: TCP
- **Service**: SMB Direct (CIFS)
- **Used by**: smbd daemon
- **Purpose**: Modern file sharing (direct over TCP)
- **Client**: Windows 2000+, modern SMB clients
- **Advantage**: Doesn't require NetBIOS, more efficient

#### Port 137 (NetBIOS Name Service)
- **Protocol**: UDP
- **Service**: NetBIOS Name Service (NBNS)
- **Used by**: nmbd daemon
- **Purpose**: Name resolution (computer ↔ IP)
- **Function**: "What is the IP for MYCOMPUTER?"

#### Port 138 (NetBIOS Datagram)
- **Protocol**: UDP
- **Service**: NetBIOS Datagram Service
- **Used by**: nmbd daemon
- **Purpose**: Broadcast messaging, browsing

## Port Scanning for Samba

### Basic Samba Port Scan
```bash
nmap -p 137,138,139,445 localhost
```

### Targeted Service Detection
```bash
nmap -sV -p 139,445 localhost
```

### All TCP Ports (to see Samba)
```bash
nmap localhost
```

### Scan from Another Machine
Replace `localhost` with the Samba server's IP address:
```bash
nmap 192.168.1.100 -p 139,445
```

## Expected Output

### When Samba is Running
```
Starting nmap ...
Interesting ports on localhost (127.0.0.1):
PORT    STATE SERVICE
137/udp open  netbios-ns
138/udp open  netbios-dgm
139/tcp open  netbios-ssn
445/tcp open  microsoft-ds

Nmap finished...
```

### When Samba is NOT Running
```
Starting nmap ...
Interesting ports on localhost (127.0.0.1):
PORT    STATE  SERVICE
137/udp closed|filtered netbios-ns
138/udp closed|filtered netbios-dgm
139/tcp closed|filtered netbios-ssn
445/tcp closed|filtered microsoft-ds

Nmap finished...
```

## Starting and Stopping Samba

### Start Samba Daemons
```bash
# Slackware:
/etc/rc.d/rc.samba start

# Debian/Ubuntu:
service smbd start
service nmbd start

# CentOS/RHEL:
systemctl start smb nmb
```

### Stop Samba Daemons
```bash
# Slackware:
/etc/rc.d/rc.samba stop

# Debian/Ubuntu:
service smbd stop
service nmbd stop

# CentOS/RHEL:
systemctl stop smb nmb
```

### Restart Samba
```bash
# Slackware:
/etc/rc.d/rc.samba restart

# Debian/Ubuntu:
service samba restart

# CentOS/RHEL:
systemctl restart smb nmb
```

### Check Status
```bash
ps aux | grep -E 'smbd|nmbd'

# Or:
service smbd status
```

## Tasks to Complete

### 1. Perform Port Scan
```bash
# Scan Samba ports:
nmap -p 137,138,139,445 localhost

# Save results:
nmap -p 137,138,139,445 localhost > samba_ports.txt
```

### 2. Document Findings
Record which ports are open/closed:

| Port | Protocol | Service | Status | Daemon |
|------|----------|---------|--------|--------|
| 137 | UDP | NetBIOS Name Service | Open | nmbd |
| 138 | UDP | NetBIOS Datagram | Open | nmbd |
| 139 | TCP | NetBIOS Session | Open | smbd |
| 445 | TCP | SMB Direct | Open | smbd |

### 3. Start/Stop Test
```bash
# Stop Samba:
sudo /etc/rc.d/rc.samba stop

# Scan again (should show closed):
nmap -p 139,445 localhost

# Start Samba:
sudo /etc/rc.d/rc.samba start

# Scan again (should show open):
nmap -p 139,445 localhost
```

### 4. Service Detection
```bash
# With version detection:
nmap -sV -p 139,445 localhost
```

Expected version info:
```
445/tcp open  microsoft-ds   Samba smbd 3.6.x
```

## Advanced Scanning

### UDP Port Scanning
```bash
nmap -sU -p 137,138 localhost
```

### Aggressive Scan
```bash
nmap -A -p 137,138,139,445 localhost
```

### OS Detection
```bash
nmap -O localhost
# Detects OS based on Samba version and responses
```

## Security Implications

### Open Samba Ports
- **Port 139/445 open**: File sharing enabled
- **Port 137/138 open**: NetBIOS enabled
- **Firewall consideration**: Should be restricted to trusted networks
- **Internet exposure**: Should NOT be open to internet

### Port Filtering

#### Restrict to Specific Hosts
```bash
# iptables (Linux Firewall)
iptables -A INPUT -s 192.168.1.0/24 -p tcp --dport 445 -j ACCEPT
iptables -A INPUT -p tcp --dport 445 -j DROP
```

#### Windows Firewall
- Exclude internet-facing networks
- Restrict to internal networks only
- Use VPN for remote access

## Relationship with Lab 5

### Port Scanning Context
- **Exercise 5.1**: Created Samba user (software level)
- **Exercise 5.2**: Identify Samba on network (port level)
- **Exercise 5.3**: Access share from Windows (client level)
- **Exercise 5.4**: Mount Windows share (client level)

---

## Files in This Exercise
- `README.md` - This file with port reference and scanning instructions
- `samba_port_scan.sh` - Optional script for automated scanning
