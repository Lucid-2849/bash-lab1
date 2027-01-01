#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <directory> <extension>"
    exit 1
fi

dir=$1
ext=${2#.}   # убираем точку, если ввели .txt

if [ ! -d "$dir" ]; then
    echo "Error: directory $dir does not exist"
    exit 1
fi

count=$(find "$dir" -maxdepth 1 -type f -name "*.$ext" -printf '.' | wc -c)
echo "Directory $dir has $count files with extension .$ext."
