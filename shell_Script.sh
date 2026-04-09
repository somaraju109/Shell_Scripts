#!/bin/bash

# Set the log directory and threshold
LOG_DIR="/var/log"
THRESHOLD=85

# Get the current usage of the log directory
current_usage=$(df -h "$LOG_DIR" | grep -v Filesystem | awk '{print $5}' | sed 's/%//g')

# Check if the usage exceeds the threshold
if [ "$current_usage" -gt "$THRESHOLD" ]; then
    echo "Log directory usage is above $THRESHOLD%. Cleaning up logs..."
    
    # Delete the messages log files
    if ls "$LOG_DIR"/messages-* 1> /dev/null 2>&1; then
        rm -f "$LOG_DIR"/messages-*
        echo "Deleted the messages log files."
    else
        echo "No messages log files found to delete."
    fi
else
    echo "Log directory usage is below $THRESHOLD%. No action needed."
fi
