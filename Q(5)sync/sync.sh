#!/bin/bash

dirA="dirA"
dirB="dirB"

echo "Only in dirA:"
comm -23 <(ls "$dirA" | sort) <(ls "$dirB" | sort)

echo
echo "Only in dirB:"
comm -13 <(ls "$dirA" | sort) <(ls "$dirB" | sort)

echo
echo "Common files content check:"
for file in $(comm -12 <(ls "$dirA" | sort) <(ls "$dirB" | sort))
do
    if cmp "$dirA/$file" "$dirB/$file" >/dev/null; then
        echo "$file: Same"
    else
        echo "$file: Different"
    fi
done
