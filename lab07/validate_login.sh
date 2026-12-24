#!/bin/bash

LOG="case/logs/auth.log"
USERS_CSV="intel/users.csv"
USERS_OLD="case/backups/users.old"
PASSWORDS_FILE="case/evidence/passwords.txt"

read -p "Enter username: " USERNAME

if [ -z "$USERNAME" ]; then
    echo "Error: no username entered" >&2
    exit 1
fi

ROLE=""
STATUS=""
SOURCE=""
EXIT_CODE=3

while IFS=',' read -r CSV_USER CSV_ROLE CSV_STATUS CSV_DEPT; do
    CSV_STATUS=${CSV_STATUS%$'\r'}
    if [ "$CSV_USER" = "$USERNAME" ]; then
        SOURCE="CURRENT"
        ROLE="$CSV_ROLE"
        STATUS="$CSV_STATUS"
        EXIT_CODE=0
        break
    fi
done < "$USERS_CSV"

if [ -z "$SOURCE" ]; then
    if grep -qx "$USERNAME" "$USERS_OLD"; then
        SOURCE="LEGACY"
        EXIT_CODE=2
    else
        SOURCE="UNKNOWN"
        EXIT_CODE=3
    fi
fi

if [ "$SOURCE" = "CURRENT" ]; then
    echo "$USERNAME: CURRENT account (role: $ROLE, status: $STATUS)"
else
    echo "$USERNAME: $SOURCE account"
fi

FAILS=$(grep -c "Failed password for $USERNAME " "$LOG" || true)
ACCEPTS=$(grep -c "Accepted password for $USERNAME " "$LOG" || true)

echo "Failed logins: $FAILS | Accepted logins: $ACCEPTS"

if [ "$FAILS" -eq 0 ]; then
    echo "Risk: NONE (no failed attempts)"
elif [ "$FAILS" -lt 5 ]; then
    echo "Risk: LOW ($FAILS failed attempts)"
elif [ "$FAILS" -lt 15 ]; then
    echo "Risk: MEDIUM ($FAILS failed attempts)"
else
    echo "Risk: HIGH ($FAILS failed attempts)"
fi

if [ "$SOURCE" = "CURRENT" ] && [ "$STATUS" = "disabled" ] && [ "$ACCEPTS" -gt 0 ]; then
    echo "WARNING: disabled account '$USERNAME' has accepted login(s)"
fi

if { [ "$SOURCE" = "LEGACY" ] || [ "$SOURCE" = "UNKNOWN" ]; } && [ "$FAILS" -gt 0 ]; then
    echo "WARNING: $SOURCE account '$USERNAME' targeted by failed logins (possible account guessing)"
fi

if [ "$SOURCE" = "CURRENT" ] && [ "$ACCEPTS" -gt 0 ] && grep -q "^$USERNAME:" "$PASSWORDS_FILE"; then
    echo "WARNING: current account '$USERNAME' has accepted logins and appears in passwords.txt"
fi

exit "$EXIT_CODE"
