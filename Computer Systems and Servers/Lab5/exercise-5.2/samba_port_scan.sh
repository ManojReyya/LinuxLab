#!/bin/bash

# Exercise 5.2: Samba Port Scanning
# Identifies Samba ports and services

echo "=== Lab 5 Exercise 5.2: Samba Port Scanning ==="
echo ""

# Samba ports
SAMBA_PORTS="137,138,139,445"

echo "Checking Samba service status..."
ps aux | grep -E 'smbd|nmbd' | grep -v grep

echo ""
echo "=== Port Scan Results ===" 
echo "Scanning ports: $SAMBA_PORTS"
echo ""

# Perform scan
nmap -p $SAMBA_PORTS localhost

echo ""
echo "=== Service Detection ===" 
nmap -sV -p 139,445 localhost

echo ""
echo "=== Port Details ===" 
echo "Port 137:  NetBIOS Name Service (UDP)"
echo "Port 138:  NetBIOS Datagram Service (UDP)"
echo "Port 139:  NetBIOS Session Service (TCP) - Legacy SMB"
echo "Port 445:  SMB Direct (TCP) - Modern SMB"
echo ""

# Alternative: netstat
echo "=== Alternative: netstat/ss ===" 
echo "Listening on Samba ports:"
netstat -tuln 2>/dev/null | grep -E ':(137|138|139|445)' || echo "netstat not available"
ss -tuln 2>/dev/null | grep -E ':(137|138|139|445)' || echo "ss not available"

echo ""
echo "=== Samba Service Information ===" 
smbstatus 2>/dev/null || echo "smbstatus command not available"
