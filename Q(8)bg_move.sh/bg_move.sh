#!/bin/bash

dir="$1"
mkdir -p "$dir/backup"

for file in "$dir"/*
do
    [ -f "$file" ] || continue
    mv "$file" "$dir/backup/" &
    echo "Moved $(basename "$file") with PID $!"
done

wait
echo "All background jobs completed."
