#!/bin/bash

source "$(dirname "$0")/check.sh" 

validate_input "$1" 

if [[ $? -eq 1 ]]; then
    echo "$1"
else
    echo "Некорректный ввод."
fi