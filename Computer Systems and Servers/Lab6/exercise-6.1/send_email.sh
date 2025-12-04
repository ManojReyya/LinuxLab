#!/bin/bash

# Exercise 6.1: Send Email Using mail
# Demonstrates various methods of sending email

echo "=== Lab 6 Exercise 6.1: Sending Email ==="
echo ""

# Check sendmail is running
ps aux | grep sendmail | grep -v grep > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "WARNING: sendmail daemon not running!"
    echo "Start with: /etc/rc.d/rc.sendmail start"
    echo ""
fi

# Example 1: Simple email to local user
echo "Example 1: Send email to bob using echo and pipe"
echo "Sending: Hello World"
echo "Hello World" | mail -s "Test Message 1" bob@localhost
echo "✓ Email sent to bob"
echo ""

# Example 2: Email from file
echo "Example 2: Send email from file"
cat > /tmp/email_message.txt << EOF
This is an email message sent from a file.
It demonstrates file input redirection.
EOF

mail -s "Test Message 2" bob@localhost < /tmp/email_message.txt
echo "✓ Email sent to bob from file"
rm /tmp/email_message.txt
echo ""

# Example 3: Email with CC
echo "Example 3: Send email with carbon copy"
echo "This is a test email with CC" | \
  mail -s "Test Message 3" bob@localhost \
  -c smith@localhost
echo "✓ Email sent to bob with CC to smith"
echo ""

# Example 4: Email with BCC
echo "Example 4: Send email with blind carbon copy"
echo "This is a test email with BCC" | \
  mail -s "Test Message 4" bob@localhost \
  -b root@localhost
echo "✓ Email sent to bob with BCC to root"
echo ""

echo "=== Email Sending Complete ==="
echo ""
echo "To verify emails were received:"
echo "  su bob"
echo "  mail"
echo "  (read messages)"
