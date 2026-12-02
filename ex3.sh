#!/bin/bash

cat /etc/hosts | while read ip nume rest
do
    if [ "$ip" != "" ] && [ "$ip" != "#" ] && [ "$nume" != "" ]; then
        ip_dns=$(nslookup "$nume" 8.8.8.8 | grep "Address:" | grep -v "#53")

        if [ "$ip_dns" != "" ]; then
            if ! echo "$ip_dns" | grep -q -w "$ip"; then
                echo "Bogus IP for $nume in /etc/hosts!"
            fi
        fi
    fi
done
