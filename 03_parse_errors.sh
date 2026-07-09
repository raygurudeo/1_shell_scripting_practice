#!/bin/bash
# -----------------------------------------------------------------------------
# Script Name: parse_errors.sh
# Description: Gathers, counts, and formats unique IP errors across multiple log files.
# Real-Time Use: Web server log analysis (Apache/Nginx), security auditing, 
#                and identifying faulty client applications or DDoS sources.
# Usage: ./parse_errors.sh /path/to/logs/*.log
# -----------------------------------------------------------------------------

# Loop through every file passed as a command-line argument
for file in "$@"; do
    # Check if the file exists and is a regular file
    if [ -f "$file" ]; then
        # Find lines with "Error" and print just the 1st column (IP address)
        grep -i "Error" "$file" | awk '{print $1}'
    else
        echo "Error: file $file not found" >&2  # Sends error messages to the terminal, not the report
    fi
# Pipe the combined output of the ENTIRE loop into the sorting utilities
done | sort | uniq -c | sed -E 's/^[[:space:]]*([0-9]+)[[:space:]]+(.*)/IP: \2 | Errors: \1/' > error_report.txt

echo "All files processed! Unified report generated in error_report.txt"
