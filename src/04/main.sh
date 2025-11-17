#!/bin/bash

cd $(dirname $0)

function color() {
    local number=$1
    case "$number" in
        1) echo "white";;
        2) echo "red";;
        3) echo "green";;
        4) echo "blue";;
        5) echo "purple";;
        6) echo "black";;      
        *) ;;
    esac
}

if [ -f "configuration" ]; then
    source configuration
else
    ERROR_FLAG=1
fi

chmod +x data.sh
source configuration
variables=("$column1_background" "$column1_font_color" "$column2_background" "$column2_font_color")
ERROR_FLAG=0

for i in {0..3}; do
    if ! [[ "${variables[i]}" =~ ^[1-6]$ ]]; then
        ERROR_FLAG=1
    fi
done

if [ $column1_background == $column1_font_color ] || [ $column2_background == $column2_font_color ]; then
    ERROR_FLAG=1
fi

if [[ $ERROR_FLAG -eq 1 ]]; then
    ./data.sh 6 1 2 4
    echo ""
    echo -e "Column 1 background = default (black)\nColumn 1 font color = default (white)\nColumn 2 background = default (red)\nColumn 2 font color = default (blue)"
else
    ./data.sh "${variables[@]}"
    echo ""
    echo "Column 1 background = $column1_background ($(color $column1_background))"
    echo "Column 1 font color = $column1_font_color ($(color $column1_font_color))"
    echo "Column 2 background = $column2_background ($(color $column2_background))"
    echo "Column 2 font color = $column2_font_color ($(color $column2_font_color))"
fi
