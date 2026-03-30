#!/bin/bash
# Script 4: Log File Analyzer
# Author: Ayeti Rishith | Course: Open Source Software
# Usage: ./script4.sh /var/log/syslog error

LOGFILE=$1
KEYWORD=${2:-"error"}

if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi


COUNT=$(grep -i "$KEYWORD" "$LOGFILE" | wc -l)

echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"
echo "----------------------------------------"
echo "Last 5 matching lines:"
echo "----------------------------------------"


grep -i "$KEYWORD" "$LOGFILE" | tail -n 5