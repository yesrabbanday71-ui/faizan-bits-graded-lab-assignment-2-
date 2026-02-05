#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 logfile"
    exit 1
fi

logfile="$1"

if [ ! -r "$logfile" ]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi

total=$(wc -l < "$logfile")
info=$(grep -c " INFO " "$logfile")
warning=$(grep -c " WARNING " "$logfile")
error=$(grep -c " ERROR " "$logfile")
recent_error=$(grep " ERROR " "$logfile" | tail -1)

date=$(date +%Y-%m-%d)
report="logsummary_$date.txt"

{
echo "Total Entries: $total"
echo "INFO: $info"
echo "WARNING: $warning"
echo "ERROR: $error"
echo "Most Recent ERROR:"
echo "$recent_error"
} > "$report"

cat "$report"
