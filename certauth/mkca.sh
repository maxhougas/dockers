#!/bin/sh

echo -n 'password: '
read -s PW
echo ''

openssl req\
 -addext 'basicConstraints=critical,CA:TRUE'\
 -subj '/C=US/ST=WI/L=Town/O=MonkeysINC/CN=monkeysinc-ca/'\
 -x509 -days 99999 -newkey rsa:2048 -passout pass:$PW\
 -keyout ca.pem -out ca.crt
