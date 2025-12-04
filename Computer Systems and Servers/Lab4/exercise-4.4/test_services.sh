#!/bin/bash

# Exercise 4.4: Test Services
# Tests FTP and Telnet connectivity

echo "=== Lab 4 Exercise 4.4: Service Testing ==="
echo ""
echo "This script tests FTP and Telnet services configured in inetd"
echo ""

# Function to test port connectivity
test_port() {
    local port=$1
    local service=$2
    
    echo -n "Testing $service on port $port: "
    
    timeout 2 bash -c "</dev/tcp/localhost/$port" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✓ OPEN"
        return 0
    else
        echo "✗ CLOSED/FILTERED"
        return 1
    fi
}

# Test FTP
echo "=== Service Connectivity Tests ==="
test_port 21 "FTP"
test_port 23 "Telnet"
echo ""

# Show inetd configuration
echo "=== Current inetd.conf Configuration ==="
echo "FTP entries:"
grep -E '^ftp' /etc/inetd.conf || echo "  (FTP disabled)"
echo ""
echo "Telnet entries:"
grep -E '^telnet' /etc/inetd.conf || echo "  (Telnet disabled)"
echo ""

# Show open ports
echo "=== Open Ports (nmap) ==="
nmap -p 21,23 localhost 2>/dev/null || echo "nmap not available"
echo ""

# Show listening ports
echo "=== Listening Ports (netstat) ==="
netstat -tuln 2>/dev/null | grep -E ':(21|23)' || echo "No FTP/Telnet ports listening"
echo ""

# Check inetd process
echo "=== inetd Process Status ==="
ps aux | grep inetd | grep -v grep || echo "inetd not running"
echo ""

# Instructions
echo "=== Manual Testing ==="
echo ""
echo "Test FTP:"
echo "  ftp localhost"
echo "  (login as bob)"
echo "  ftp> help          (show commands)"
echo "  ftp> ls            (list files)"
echo "  ftp> put file.txt  (upload)"
echo "  ftp> get file.txt  (download)"
echo "  ftp> quit          (exit)"
echo ""
echo "Test Telnet:"
echo "  telnet localhost"
echo "  (login as bob)"
echo "  bob@localhost:~$ pwd"
echo "  bob@localhost:~$ ls"
echo "  bob@localhost:~$ exit"
echo ""
