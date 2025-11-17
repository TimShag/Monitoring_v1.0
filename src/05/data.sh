#!/bin/bash

Path="$1"

echo "Total number of folders (including all nested ones) = " $(find $Path -type d | wc -l)

echo "TOP 5 folders of maximum size arranged in descending order (path and size):" 
du -h --max-depth=1 "$Path" 2>/dev/null | sort -hr | head -n 6 | tail -n +2 | awk '{printf "%d - %s, %s\n", NR, $2, $1}'

echo "Total number of files = " $(find $Path -type f | wc -l)

echo "Number of:  "
echo "Configuration files (with the .conf extension) = " $(find $Path -name "*.conf" -type f  2>/dev/null | awk 'END{print NR}')
echo "Text files = "  $(find $Path -name "*.txt" -o -name "*.md" -o -name "*.csv" -type f  2>/dev/null | awk 'END{print NR}')
echo "Executable files = " $(find $Path -type f -executable 2>/dev/null | awk 'END{print NR}')
echo "Log files (with the extension .log) = " $(find $Path -name "*.log"  2>/dev/null | awk 'END{print NR}')
echo "Archive files = " $(find $Path -name '*.tar' -o -name '*.zip' -o -name '*.7z' -o -name '*.rar' -o -name '*.gz'  2>/dev/null | awk 'END{print NR}')
echo "Symbolic links = " $(find $Path -type l  2>/dev/null | awk 'END{print NR}')

echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
counter1=1
find "$Path" -type f -exec du -h {} + 2>/dev/null | sort -rh | head -n 10 | while read -r size file; do
    filename=$(basename "$file")
    ext="${filename##*.}"
    if [[ "$filename" == "$ext" ]]; then
        echo "$counter1 - $file, ${size}B"
    else
        echo "$counter1 - $file, ${size}B, $ext"
    fi
    ((counter1++))
done

echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
counter2=1
find "$Path" -type f -executable -exec du -h {} + 2>/dev/null | sort -rh | head -n 10 | while read -r size file; do
    echo "$counter2 - $file, ${size}B, $(md5sum "$file" | cut -d ' ' -f 1)"
    ((counter2++))
done