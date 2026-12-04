#!/bin/bash

search_dir="exam-data"

if [ ! -d "$search_dir" ]; then
	echo "Error, Directory not found"
	exit 1
fi

log_count=0
total_lines=0
