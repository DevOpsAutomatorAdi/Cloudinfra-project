#!/bin/bash

LOG_FILE="/var/log/nginx/access.log"
TEMP_FILE="/tmp/blocked_ips.txt"
THRESHOLD=3


grep " 429 " $LOG_FILE | cut -d' ' -f1 | sort | uniq -c > $TEMP_FILE


while read count ip
do
    if [ "$count" -gt "$THRESHOLD" ]; then

        
        sudo ufw status | grep "$ip" > /dev/null

        if [ $? -ne 0 ]; then
            sudo ufw deny from $ip
            echo "Blocked malicious IP: $ip"
        fi

    fi
done < $TEMP_FILE
