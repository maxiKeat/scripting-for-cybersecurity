#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <failed_attempt_count>" >&2
    exit 1
fi

COUNT=$1

if [ "$COUNT" -ge 30 ]; then
    echo "Risk: CRITICAL ($COUNT failed attempts)"
elif [ "$COUNT" -ge 10 ]; then
    echo "Risk: HIGH ($COUNT failed attempts)"
elif [ "$COUNT" -ge 5 ]; then
    echo "Risk: MEDIUM ($COUNT failed attempts)"
else
    echo "Risk: LOW ($COUNT failed attempts)"
fi
