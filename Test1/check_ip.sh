#!/bin/bash

ip="$1"

if [ "$#" -ne 1 ]
	echo"Error"
	exit 1

auth_log = "exam-data/case/logs/auth.log"
firewall_log = "exam-data/case/logs/firewall.log"
iocs_file = "exam-data/intel/iocs.txt"

failed=$(grep -wc -l | grep -c "failed password")
accepted=$(grep -wc -l | grep -c "Accepted password")

if [ "$failed" -eq 0 ]; then
	risk="NONE"
elif [ "$failed" -le 4]; then
	risk="LOW"
elif [ "$failed" -le 9]; then
        risk="MEDIUM"
else
	risk="HIGH"
fi