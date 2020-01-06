#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error, the commit statement is required."
    exit 1
fi
stat=$1
git status
git add .
git commit -m "$stat"
git push
