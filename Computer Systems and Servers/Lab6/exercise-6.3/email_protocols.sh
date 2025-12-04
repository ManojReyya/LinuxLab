#!/bin/bash

# Exercise 6.3: Email Protocols
# Displays email protocol information and checks service status

echo "=== Lab 6 Exercise 6.3: Email Protocols ==="
echo ""

echo "=== SMTP (Simple Mail Transfer Protocol) ==="
echo "Port: 25 (default), 587 (submission), 465 (smtps)"
echo "Purpose: Send mail from client to server"
echo "Service: sendmail (or postfix, exim, etc.)"
echo ""

echo "=== POP3 (Post Office Protocol 3) ==="
echo "Port: 110 (default), 995 (POP3S with SSL)"
echo "Purpose: Retrieve mail from server to client"
echo "Service: in.popd (usually via inetd)"
echo ""

echo "=== IMAP (Internet Message Access Protocol) ==="
echo "Port: 143 (default), 993 (IMAPS with SSL)"
echo "Purpose: Access mail on server (doesn't download)"
echo "Advantage: Better than POP3 for multiple devices"
echo ""

echo "=== Service Status ==="
echo ""

echo "Checking SMTP (sendmail):"
ps aux | grep sendmail | grep -v grep
if [ $? -eq 0 ]; then
    echo "Status: ✓ Running"
else
    echo "Status: ✗ Not running"
fi
echo ""

echo "Checking POP3 (in inetd):"
grep "^pop3" /etc/inetd.conf 2>/dev/null
if [ $? -eq 0 ]; then
    echo "Status: ✓ Enabled in inetd.conf"
else
    echo "Status: ✗ Not enabled in inetd.conf"
fi
echo ""

echo "=== Port Status ==="
netstat -tuln 2>/dev/null | grep -E ':(25|110|143|587|993|995)' || \
  echo "netstat not available"

echo ""
echo "=== To Test Protocols ==="
echo ""
echo "SMTP Test:"
echo "  telnet localhost 25"
echo ""
echo "POP3 Test:"
echo "  telnet localhost 110"
echo ""
echo "After POP3 is enabled in inetd:"
echo "  1. Edit /etc/inetd.conf"
echo "  2. Uncomment POP3 line"
echo "  3. testparm"
echo "  4. kill -HUP \$(pidof inetd)"
echo "  5. telnet localhost 110"
