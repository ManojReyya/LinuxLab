#!/bin/bash

# Exercise 4.3: Signal Reference
# Displays system signals and creates a reference document

OUTPUT_FILE="signal_reference_$(date +%Y%m%d_%H%M%S).txt"

echo "=== Lab 4 Exercise 4.3: UNIX Signals Reference ===" > "$OUTPUT_FILE"
echo "Generated: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== All System Signals (kill -l) ===" >> "$OUTPUT_FILE"
kill -l >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Signal Names and Numbers ===" >> "$OUTPUT_FILE"
kill -l | tr ' ' '\n' | nl >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Signal Documentation ===" >> "$OUTPUT_FILE"
echo "To view detailed signal information, run:" >> "$OUTPUT_FILE"
echo "  man 7 signal" >> "$OUTPUT_FILE"
echo "  man signal" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Common Signals (1-31) ===" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "SIGNALS 1-9 (Essential):" >> "$OUTPUT_FILE"
echo "1  - SIGHUP   - Hangup (close terminal)" >> "$OUTPUT_FILE"
echo "2  - SIGINT   - Interrupt (Ctrl+C)" >> "$OUTPUT_FILE"
echo "3  - SIGQUIT  - Quit (Ctrl+\\)" >> "$OUTPUT_FILE"
echo "4  - SIGILL   - Illegal instruction" >> "$OUTPUT_FILE"
echo "5  - SIGTRAP  - Trace trap (debugging)" >> "$OUTPUT_FILE"
echo "6  - SIGABRT  - Abort signal" >> "$OUTPUT_FILE"
echo "7  - SIGBUS   - Bus error" >> "$OUTPUT_FILE"
echo "8  - SIGFPE   - Floating point exception" >> "$OUTPUT_FILE"
echo "9  - SIGKILL  - Kill (force terminate - cannot be caught)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "SIGNALS 10-31 (Important):" >> "$OUTPUT_FILE"
echo "10 - SIGUSR1  - User-defined signal 1" >> "$OUTPUT_FILE"
echo "11 - SIGSEGV  - Segmentation fault" >> "$OUTPUT_FILE"
echo "12 - SIGUSR2  - User-defined signal 2" >> "$OUTPUT_FILE"
echo "13 - SIGPIPE  - Broken pipe" >> "$OUTPUT_FILE"
echo "14 - SIGALRM  - Alarm clock" >> "$OUTPUT_FILE"
echo "15 - SIGTERM  - Termination (graceful)" >> "$OUTPUT_FILE"
echo "17 - SIGCHLD  - Child process terminated" >> "$OUTPUT_FILE"
echo "18 - SIGCONT  - Continue after stop" >> "$OUTPUT_FILE"
echo "19 - SIGSTOP  - Stop (cannot be caught)" >> "$OUTPUT_FILE"
echo "20 - SIGTSTP  - Terminal stop (Ctrl+Z)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "Signal reference saved to: $OUTPUT_FILE"
echo ""
echo "View the file:"
echo "  cat $OUTPUT_FILE"
echo "  less $OUTPUT_FILE"
