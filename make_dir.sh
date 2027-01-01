#!/bin/bash
dirname=$(date +%Y-%m-%d)

if [ -d "$dirname" ]; then
    echo "Directory exists: $dirname"
else
    mkdir "$dirname" && echo "Directory created: $dirname"
fi
