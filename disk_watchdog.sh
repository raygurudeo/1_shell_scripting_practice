#!/bin/bash
# -----------------------------------------------------------------------------
# Script Name: disk_watchdog.sh
# Description: Monitors system disk usage and alerts if any mount point exceeds 80%.
# Real-Time Use: Automated server health monitoring. This script is typically 
#                scheduled via cron to run every hour and send email/Slack alerts.
# -----------------------------------------------------------------------------

# Step 1: Gather raw disk data, isolate usage & mount columns, clean headers/symbols
df -h | awk '{print $5, $6}' | grep -v Use% | tr -d '%' | while read usage mountpoint; do
    # Step 2: Perform mathematical comparison using the integer variable
    if [ "$usage" -gt 80 ]; then
        # Step 3: Trigger the targeted descriptive alert
        echo "Warning: Disk Space Critical at ${usage} ${mountpoint}"
    fi
done