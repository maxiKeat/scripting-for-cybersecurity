#!/bin/bash
SCORE=$1
if [ "$SCORE" -ge 75 ]; then
    echo "HIGH"
elif [ "$SCORE" -ge 90 ]; then
    echo "CRITICAL"
else
    echo "LOW"
fi
