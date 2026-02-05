#!/bin/bash

pass_all=0
fail_one=0

while IFS=',' read -r roll name m1 m2 m3
do
    fails=0
    for m in $m1 $m2 $m3
    do
        if [ "$m" -lt 33 ]; then
            ((fails++))
        fi
    done

    if [ "$fails" -eq 0 ]; then
        echo "Passed All: $roll $name"
        ((pass_all++))
    elif [ "$fails" -eq 1 ]; then
        echo "Failed One Subject: $roll $name"
        ((fail_one++))
    fi
done < marks.txt

echo "Total Passed All: $pass_all"
echo "Total Failed One Subject: $fail_one"
