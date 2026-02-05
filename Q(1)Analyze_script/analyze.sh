#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

path="$1"

if [ -f "$path" ]; then
    echo "File Analysis:"
    wc "$path"
elif [ -d "$path" ]; then
    echo "Directory Analysis:"
    echo "Total files: $(find "$path" -type f | wc -l)"
    echo "Text files (.txt): $(find "$path" -type f -name "*.txt" | wc -l)"
else
    echo "Error: Path does not exist."
fi
