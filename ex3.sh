#!/bin/bash

verifica_ip() {
    ip_dns=$(nslookup "$1" "$3" | grep "Address:" | grep -v "#53")

    if [ "$ip_dns" != "" ]; then
        if ! echo "$ip_dns" | grep -q -w "$2"; then
            echo "Bogus IP for $1 in /etc/hosts!"
        fi
    fi
}

cat /etc/hosts | while read ip nume rest
do
    if [ "$ip" != "" ] && [ "$ip" != "#" ] && [ "$nume" != "" ]; then
        verifica_ip "$nume" "$ip" "8.8.8.8"
    fi
done
