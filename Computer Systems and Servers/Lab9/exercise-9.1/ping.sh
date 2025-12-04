#!/bin/bash

# Exercise 9.1: Network Host Discovery
# Ping all hosts in specified range and report alive hosts

echo "=== Lab 9 Exercise 9.1: Network Host Discovery ==="
echo ""

# Change this to your network range
NETWORK="192.168.0"

echo "Scanning network: $NETWORK.{1..255}"
echo "This may take several minutes..."
echo ""

# Count alive hosts
ALIVE=0

for ip in $NETWORK.{1..255}; do
  ping $ip -c 2 &> /dev/null
  if [ $? -eq 0 ]; then
    echo "$ip is alive"
    ALIVE=$((ALIVE + 1))
  fi
done

echo ""
echo "=== Scan Complete ==="
echo "Total alive hosts: $ALIVE"
