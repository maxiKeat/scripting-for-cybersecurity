#!/bin/bash

LOGFILE="$1"

# 2. Exit 1 with usage message on standard error if no argument is given
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile>" >&2
    exit 1
fi

# 3. Exit 2 if the file does not exist
if [ ! -f "$LOGFILE" ]; then
    echo "Error: file not found: $LOGFILE" >&2
    exit 2
fi

FAILED_LINES=$(grep "Failed password" "$LOGFILE")

# 4. Total number of Failed password events (0 if none)
if [ -z "$FAILED_LINES" ]; then
    FAILED_COUNT=0
else
    FAILED_COUNT=$(printf "%s\n" "$FAILED_LINES" | wc -l)
fi

echo "Failed password events: $FAILED_COUNT"

# 5. Single IP address responsible for the most failed attempts
if [ "$FAILED_COUNT" -eq 0 ]; then
    echo "Top offending IP: none"
else
    TOP_IP=$(printf "%s\n" "$FAILED_LINES" | awk '{
        for (i = 1; i <= NF; i++) {
            if ($i == "from" && (i + 1) <= NF) {
                print $(i + 1)
            }
        }
    }' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $2, "(" $1 " attempts)"}')
    echo "Top offending IP: $TOP_IP"
fi

# 6. Three busiest source IPs, reusing top3.sh
echo "Three busiest source IPs:"
if [ -x "./top3.sh" ]; then
    awk '{
        for (i = 1; i <= NF; i++) {
            if ($i == "from" && (i + 1) <= NF) {
                print $(i + 1)
            }
        }
    }' "$LOGFILE" | ./top3.sh
else
    echo "  (./top3.sh not found or not executable)" >&2
fi

# 7. Three most-targeted usernames
echo "Three most-targeted usernames:"
if [ "$FAILED_COUNT" -eq 0 ]; then
    echo "  none"
else
    printf "%s\n" "$FAILED_LINES" | awk '{
        for (i = 1; i <= NF; i++) {
            if ($i == "for") {
                if ($(i + 1) == "invalid" && $(i + 2) == "user" && (i + 3) <= NF) {
                    print $(i + 3)
                } else if ((i + 1) <= NF) {
                    print $(i + 1)
                }
            }
        }
    }' | sort | uniq -c | sort -nr | head -n 3 | awk '{print "  " $2 ": " $1}'
fi

# 8. Exit 0 on success
exit 0
