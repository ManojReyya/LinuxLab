#!/bin/bash

# Exercise 4.2: Network Scan
# Performs comprehensive network scanning to identify open ports and services

OUTPUT_FILE="network_scan_$(date +%Y%m%d_%H%M%S).txt"

echo "=== Lab 4 Exercise 4.2: Network Process Scanning ===" > "$OUTPUT_FILE"
echo "Generated: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "Performing network scan on localhost..."
echo ""

# Basic nmap scan
echo "=== Basic nmap Scan ===" >> "$OUTPUT_FILE"
nmap localhost >> "$OUTPUT_FILE" 2>&1
echo "" >> "$OUTPUT_FILE"

# Service version detection
echo "=== Service Version Detection ===" >> "$OUTPUT_FILE"
nmap -sV localhost >> "$OUTPUT_FILE" 2>&1
echo "" >> "$OUTPUT_FILE"

# Check specific ports
echo "=== Check Common Ports ===" >> "$OUTPUT_FILE"
echo "Checking ports: 21 (FTP), 22 (SSH), 23 (Telnet), 25 (SMTP), 110 (POP3)" >> "$OUTPUT_FILE"
nmap -p 21,22,23,25,110,143,443 localhost >> "$OUTPUT_FILE" 2>&1
echo "" >> "$OUTPUT_FILE"

# Network statistics
echo "=== Network Statistics ===" >> "$OUTPUT_FILE"
echo "System IP Address:" >> "$OUTPUT_FILE"
ifconfig 2>/dev/null | grep "inet " >> "$OUTPUT_FILE" || ip addr show >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

# Listening ports (alternative method)
echo "=== Listening Ports (using netstat) ===" >> "$OUTPUT_FILE"
netstat -tuln 2>/dev/null >> "$OUTPUT_FILE" || ss -tuln >> "$OUTPUT_FILE"

echo "Network scan complete."
echo ""
echo "Results saved to: $OUTPUT_FILE"
echo ""
echo "View the results:"
echo "  cat $OUTPUT_FILE"
echo "  less $OUTPUT_FILE"
