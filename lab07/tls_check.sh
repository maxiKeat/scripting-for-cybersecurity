#!/bin/bash

CONF=$1
DEBUG=$(grep '^debug=' "$CONF" | cut -d'=' -f2)

if [ -z "$DEBUG" ]; then
    echo "$CONF: no debug setting"
elif [ "$DEBUG" = "true" ]; then
    echo "$CONF: WARNING - debug mode is ON"
elif [ "$DEBUG" = "false" ]; then
    echo "$CONF: debug mode is off"
else
    echo "$CONF: unexpected debug value '$DEBUG'"
fi

TLS=$(grep '^tls=' "$CONF" | cut -d'=' -f2)

if [ -z "$TLS" ]; then
    echo "$CONF: no tls setting"
elif [ "$TLS" = "true" ]; then
    echo "$CONF: tls=true is set"
elif [ "$TLS" = "false" ]; then
    echo "$CONF: tls=true is NOT set (tls=false)"
else
    echo "$CONF: unexpected tls value '$TLS'"
fi
