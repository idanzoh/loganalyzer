#!/bin/bash

#
# log analyzer by idan zohar 28.11.25
# TODO: comment on functions
set +x

main() {
while IFS= read -r line; do
    echo find_ip $line
done < /var/log/syslog
}

find_ip() {
    echo "$1" | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}'
}

main