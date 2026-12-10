#!/usr/bin/env bash

find . -type f -not -path "*/__pycache__/*" -not -path "*/.git/*" | while read -r file; do
    echo "========================================"
    echo "Файл: $file"
    echo "========================================"
    cat "$file"
    echo ""
done