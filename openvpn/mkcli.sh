#!/bin/sh

client=${1:-'cli'}
sed -i 's:_NAME:testcli:' openssl.cnf
openssl req -x509 -days 99999 -noenc -newkey rsa -keyout ${1:-'cli'}i.pem -out ${1:-'cli'}.crt -CA ca.crt -CAkey ca.pem --config openssl.cnf
sed -i 's:testcli:_NAME:' openssl.cnf
