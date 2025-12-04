#!/bin/bash

# Exercise 6.2: Check Email Status
# Displays email information for the current user

echo "=== Lab 6 Exercise 6.2: Checking Email ==="
echo ""

# Get current user
CURRENT_USER=$(whoami)

echo "Current user: $CURRENT_USER"
echo ""

# Check if user is bob
if [ "$CURRENT_USER" != "bob" ]; then
    echo "NOTE: You are logged in as '$CURRENT_USER', not 'bob'"
    echo "To check bob's email, run: su bob"
    echo ""
fi

# Check mailbox file
MAILBOX="/var/spool/mail/$CURRENT_USER"

if [ ! -f "$MAILBOX" ]; then
    echo "No mailbox found for user: $CURRENT_USER"
    echo "Location: $MAILBOX"
    exit 1
fi

# Show mailbox size and modification time
echo "Mailbox: $MAILBOX"
ls -lh "$MAILBOX"
echo ""

# Count messages
MESSAGE_COUNT=$(grep -c "^From " "$MAILBOX" 2>/dev/null || echo "0")
echo "Total messages: $MESSAGE_COUNT"
echo ""

# Show recent messages
echo "=== Recent Messages ==="
if [ "$MESSAGE_COUNT" -gt 0 ]; then
    # Extract from, subject, date headers
    echo "Message headers:"
    echo ""
    
    grep -E "^From |^Subject:|^Date:" "$MAILBOX" | head -30
else
    echo "No messages in mailbox"
fi

echo ""
echo "To read email interactively:"
echo "  mail"
echo ""
echo "Or switch to bob and check:"
echo "  su bob"
echo "  mail"
