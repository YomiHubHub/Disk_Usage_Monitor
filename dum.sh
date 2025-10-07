#!/bin/bash

# Set  threshhold
THRESHOLD=80

# Recipient Email for alert
EMAIL=abayomi.olowu25@gmail.com

HOSTNAME=$(hostname)

# Get current disk usage
USAGE=$(df -h / | awk 'NR==2 {print $5} ' | cut -d'%' -f1)

# Compare usage with threshold
if [ "$USAGE" -gt "THRESHOLD" ]; then
    # Create email alert message
    SUBJECT="Disk Usage Alert on $HOSTNAME"
    MESSAGE="Waning: Disk usage on $HOSTNAME has reached ${USAGE}%.
Threshold: ${THRESHOLD}%.
please check disk space immediately.

Timestamp: $(date)
___________________________________
Disk usage details:
$(df -h)
___________________________________"

echo "$MESSAGE"
    echo "$MESSAGE" | mail -s "$SUBJECT" "$EMAIL"
else
    echo "Disk usage is under control: ${USAGE}%"
fi
