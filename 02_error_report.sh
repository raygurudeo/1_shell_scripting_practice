#!/bin/bash
# Script to check the server.log file and find the line with error and IP address associated with that error and print uniqly. it will re-arrange the output and print for no. of error occured for each IP

if [ -f "$1" ]; then
    grep -i "Error" "$1" | awk '{print $1}' | sort | uniq -c | sed -E 's/^[[:space:]]*([0-9]+)[[:space:]]+(.*)/IP: \2 | Errors: \1/'> error_report.txt
    echo "Report generated successfully in error_report.txt"
else
    echo "Error: file $1 not found"
fi

# if [ -f "$1" ]: Safely checking if a user-provided file exists.
# grep & awk: Extracting specific data patterns and fields.
# sort & uniq -c: Gathering metrics and counting occurrences accurately.
# sed -E: Using advanced regular expressions to transform raw text into a clean report format
