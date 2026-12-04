#!/bin/bash

users_file="exam-data/intel/users.csv"
auth_log="exam-data/case/logs/auth.log"

if [ ! -f "$users_file" ]; then
	echo "Error, user file not found."
	exit 1
fi

if [ ! -f "$auth_log" ]; then
	echo "Error auth file not found"
	exit 1
fi
