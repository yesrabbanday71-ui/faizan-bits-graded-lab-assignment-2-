#!/bin/bash

words=$(tr -cs '[:alpha:]' '\n' < input.txt)

echo "Longest word: $(echo "$words" | awk '{print length, $0}' | sort -nr | head -1 | cut -d' ' -f2)"
echo "Shortest word: $(echo "$words" | awk '{print length, $0}' | sort -n | head -1 | cut -d' ' -f2)"

total_len=$(echo "$words" | awk '{sum+=length} END {print sum}')
count=$(echo "$words" | wc -l)

echo "Average word length: $((total_len / count))"
echo "Unique words: $(echo "$words" | sort | uniq | wc -l)"
