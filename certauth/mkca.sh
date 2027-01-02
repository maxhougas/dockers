#!/bin/sh

PATHROOT=$(realpath $0 | grep -Po '^.*(?=/)')
if [ $(realpath .) != "$PATHROOT" ]; then
 echo 'Run from directory'
 exit 1
fi

echo -n 'password: '
read -s PW
echo ''

openssl req\
 -addext 'basicConstraints=critical,CA:TRUE'\
 -subj $(sed '1!d' subj)"ca/" \
 -x509 -days 99999 -newkey rsa:2048 -passout pass:$PW\
 -keyout ca.pem -out ca.crt
