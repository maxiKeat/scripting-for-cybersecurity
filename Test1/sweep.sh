#!bin/bash

iocs_file= "exam-data/intel/iocs.txt"
total_matches=0

	for ioc in "$iocs.txt"; do
	
log_count=0
for logflile in exam-data/case/logs/*.log; do
	[ -e "$logfile" ] | continue

