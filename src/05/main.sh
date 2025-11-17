#!/bin/bash
cd $(dirname $0)
dir=$1

if [ -f data.sh ]; then
    if [[ $# -eq 1 ]]; then
        if [[ -d "$dir" ]]; then
            start=$(date +%s.%N)
            . ./data.sh
            stop=$(date +%s.%N)
            duration=$( echo "$stop - $start" | bc)
            if ! [[ $(echo "$duration" | cut -d '.' -f 1) ]]; then
                echo "Script execution time (in seconds) = 0$duration"
            else
                echo "Script execution time (in seconds) = $duration"
            fi
        else
            echo "Directory $1 not found"
        fi
    else
        echo -e "1 parameter must be entered\nUsage: bash main.sh <dir_name>"
    fi
else
    echo "data.sh not found"
fi