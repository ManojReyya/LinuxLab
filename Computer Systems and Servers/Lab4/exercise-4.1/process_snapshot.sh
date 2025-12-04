#!/bin/bash

# Exercise 4.1: Process Snapshot
# Captures process information for analysis

OUTPUT_FILE="process_snapshot_$(date +%Y%m%d_%H%M%S).txt"

echo "=== Lab 4 Exercise 4.1: Process Information Snapshot ===" > "$OUTPUT_FILE"
echo "Generated: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Total Number of Processes ===" >> "$OUTPUT_FILE"
PROCESS_COUNT=$(($(ps aux | wc -l) - 1))
echo "Total processes running: $PROCESS_COUNT" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Top 10 CPU-Intensive Processes ===" >> "$OUTPUT_FILE"
ps aux --sort=-%cpu | head -11 >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Top 10 Memory-Intensive Processes ===" >> "$OUTPUT_FILE"
ps aux --sort=-%mem | head -11 >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Process Tree ===" >> "$OUTPUT_FILE"
pstree >> "$OUTPUT_FILE" 2>/dev/null || echo "pstree not available" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"

echo "=== Interactive top Output (batch mode) ===" >> "$OUTPUT_FILE"
top -b -n 1 >> "$OUTPUT_FILE" 2>/dev/null || echo "top not available" >> "$OUTPUT_FILE"

echo "Process snapshot saved to: $OUTPUT_FILE"
echo ""
echo "View the file:"
echo "  cat $OUTPUT_FILE"
echo "  less $OUTPUT_FILE"
