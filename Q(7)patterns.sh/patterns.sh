#!/bin/bash

tr -cs '[:alpha:]' '\n' < "$1" | tr 'A-Z' 'a-z' | while read word
do
    if [[ "$word" =~ ^[aeiou]+$ ]]; then
        echo "$word" >> vowels.txt
    elif [[ "$word" =~ ^[^aeiou]+$ ]]; then
        echo "$word" >> consonants.txt
    elif [[ "$word" =~ ^[^aeiou].*[aeiou] ]]; then
        echo "$word" >> mixed.txt
    fi
done
