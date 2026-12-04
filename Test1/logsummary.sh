#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: $0 logfiles"
	exit 1
fi

if [ ! -e "$file" ]; then
	echo "Error: file does not exist"
	exit 2
fi



