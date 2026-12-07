#!/bin/bash
# Checks whether the local web server answers with HTTP 200

STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$STATUS" -eq 200 ]; then
    echo "OK"
else
    echo "FAIL $STATUS"
    exit 1
fi
